"""Strict bounded loading of the package's original proof inputs."""
if not __debug__:
    raise RuntimeError("Assertions are required.")

import gzip
import hashlib
import json
from pathlib import Path

from . import proof

HERE = Path(__file__).resolve().parent
MAX_FILE = 16 << 20
MAX_TOTAL = 48 << 20


class Data:
    def __init__(self):
        self.manifest = proof.load(HERE / "manifest.json")
        manifest = self.manifest
        assert manifest["format"] == "fivecube-endpoint-zero-120-v1"
        assert manifest["complete"] is True, "The source package is not complete."
        assert manifest["x4"] == [0, 1, 4, 120] and manifest["o3"] == [33, 62, 91]
        assert manifest["maximum_round"] == 9 and manifest["empty_board_complete"] is False
        assert set(manifest["sources"]) == {"main43", "main81", "early100"}
        self.blobs, self.objects = {}, {}
        total = 0
        for name, expected in manifest["files"].items():
            assert isinstance(name, str) and name.endswith(".gz")
            relative = Path(name)
            assert len(relative.parts) == 1 and relative.name == name and not relative.is_absolute()
            assert set(expected) == {"bytes", "sha256", "decoded_bytes"}
            assert type(expected["bytes"]) is int and 0 < expected["bytes"] <= MAX_FILE
            assert type(expected["decoded_bytes"]) is int and 0 < expected["decoded_bytes"] <= MAX_FILE
            path = HERE / "data" / relative
            assert path.is_file() and not path.is_symlink()
            raw = path.read_bytes()
            assert len(raw) == expected["bytes"] and hashlib.sha256(raw).hexdigest() == expected["sha256"]
            with gzip.open(path, "rb") as source:
                blob = source.read(expected["decoded_bytes"] + 1)
            assert len(blob) == expected["decoded_bytes"]
            total += len(blob)
            assert total <= MAX_TOTAL
            self.blobs[name] = blob
        referenced = set()
        for source in manifest["sources"].values():
            assert set(source) == {"table", "coverage", "books"}
            referenced |= {source["table"], source["coverage"]} | set(source["books"].values())
            assert all(str(int(i)) == i and int(i) >= 0 for i in source["books"])
        assert set(manifest["literals"]) == {"both_inner", "owned_collisions", "collision"}
        referenced |= set(manifest["literals"].values())
        assert referenced == set(self.blobs)

    def json(self, name):
        assert name in self.blobs and name.endswith(".json.gz")
        if name not in self.objects:
            self.objects[name] = json.loads(self.blobs[name], object_pairs_hook=proof.bulk.unique_object,
                                           parse_constant=proof.bulk.reject_constant)
        return self.objects[name]

    def table(self, name):
        return self.json(self.manifest["sources"][name]["table"])

    def coverage(self, name):
        return self.blobs[self.manifest["sources"][name]["coverage"]]

    def books(self, name):
        return {int(i): self.json(path) for i, path in self.manifest["sources"][name]["books"].items()}

    def literal(self, name):
        return self.json(self.manifest["literals"][name])

    def path(self, name):
        assert name in self.blobs
        return HERE / "data" / name
