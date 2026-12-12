"""Bounded selector serialization for candidate snapshots.

Reads the unchanged native get() API under the caller's writer lease.
It does not construct, accept, import, or resume a certificate.
"""
if not __debug__:
    raise RuntimeError("Assertions required")

from array import array
from collections import Counter
from pathlib import Path
import os
import sys

CHUNK_TOKENS = 16384
RSS_INTERVAL_TOKENS = 1048576


def write_selector(path, cover, expected_count, check_rss, *, excluded_flags=(1,)):
    """Write the exact little-endian uint32 selector with at most 64 KiB buffered."""
    path = Path(path)
    flags = cover.flags
    total, next_token = len(flags), cover.next_token
    assert total > 0 and type(expected_count) is int and 0 <= expected_count <= total
    assert type(next_token) is int and 1 <= next_token <= 0xfffffffe
    assert excluded_flags and all(type(flag) is int and 0 <= flag <= 255 for flag in excluded_flags)
    excluded_flags = frozenset(excluded_flags)
    get = cover.get
    covered, written = 0, 0
    gaps = Counter()
    rss_samples = []
    with path.open("xb") as stream:
        for begin in range(0, total, CHUNK_TOKENS):
            end = min(total, begin + CHUNK_TOKENS)
            values = array("I", (get(index) for index in range(begin, end)))
            assert values.itemsize == 4 and len(values) == end - begin
            for offset, token in enumerate(values):
                flag = flags[begin + offset]
                assert 0 <= token < next_token
                assert not token or flag not in excluded_flags
                if token:
                    covered += 1
                else:
                    gaps[int(flag)] += 1
            if sys.byteorder != "little":
                values.byteswap()
            raw = memoryview(values).cast("B")
            try:
                assert raw.nbytes == 4 * (end - begin)
                # Measure while the bounded live buffer is resident. No cap is
                # raised and no full-size allocation is hidden before a check.
                if begin == 0 or begin % RSS_INTERVAL_TOKENS == 0 or end == total:
                    rss_samples.append(dict(check_rss()))
                assert stream.write(raw) == raw.nbytes
                written += raw.nbytes
            finally:
                raw.release()
            del values
        stream.flush()
        os.fsync(stream.fileno())
    assert cover.next_token == next_token, "Snapshot source changed during read"
    assert written == path.stat().st_size == 4 * total
    assert covered == expected_count, "Selector/committed-gain count disagreement"
    assert covered + sum(gaps.values()) == total
    return covered, gaps, {
        "bytes": written, "chunk_tokens": CHUNK_TOKENS,
        "max_buffer_bytes": 4 * CHUNK_TOKENS,
        "rss_interval_tokens": RSS_INTERVAL_TOKENS,
        "live_chunk_rss_samples": rss_samples,
    }
