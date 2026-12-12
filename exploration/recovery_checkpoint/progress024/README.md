# Canonical third-package recovery

The script copies the exact selected proof inputs from checkpoint `7ae28e5bcd44ee88c5459d77542f06d1328eec0b` into public base `f7232aa80ceda17f7f09c7cc878d995440cc6618`. The second adapter uses the reviewed cache fix at `8ff7c63cc5fa630e843e13b1f88114f2d5c1f3ad`.

Preparation authenticates the completed research third receipt and all 136 of its inputs, verifies the public base's 32 shared primitive pins, copies 97 selected code/data inputs, and omits all 17 prerequisite research receipts. The three additional root receipts are absent too. New canonical receipts are generated only by the corresponding full replay.

## Commands

Run from any directory with Python 3 and the repository's existing native-checker dependencies (including a C++20 compiler). The source repository must contain all three pinned commits.

```sh
python3 -B recover_canonical.py prepare \
  --source-repo /path/to/research-checkout \
  --target /path/to/isolated-canonical \
  --create-target

python3 -B recover_canonical.py run \
  --target /path/to/isolated-canonical \
  --gates all --timeout 7200

python3 -B recover_canonical.py emit \
  --target /path/to/isolated-canonical --contents
```

Omit `--create-target` when the target is already a clean checkout of the pinned public base. Preparation refuses an existing third package. No Git index or ref is modified.

To split work, use `run --gates NAME ...`. The machine-readable gate plan gives all dependencies. A single gate owns its own lease; short state updates are locked. Independent gates can share an already prepared checkout. All source files, documentation pinned by a gate, and ancestor initializers must stay frozen throughout the replay. Retrying completed work requires `--resume`, which rehashes all immutable inputs and every completed receipt's proof inputs before skipping that gate.

## Exact verification modes

There are 15 module-mode ingredient gates and 5 file-mode composition gates. The script preserves this distinction because loaded-module inputs are part of the deterministic receipts. It sets `PYTHONPATH` to the canonical `ordinary-5x5x5` directory, disables user-site imports and bytecode writes, and runs every gate in a fresh process. Default receipt destinations are retained, including the two verifiers with no alternate report option.

The root composition gates are `normal_prefix`, `early_controller`, `old_fourths`, `third`, and `seconds`. `normal_prefix` depends on the first three sources; `early_controller` depends on six early-source gates; `third` requires both fourth controllers and the normal prefix; `seconds` requires the third and old-fourths receipts. The owned fourth controller is one of the 15 module-mode ingredient gates.

## Relocation changes

Only declared import/path substitutions are applied in the two owned-controller files, early0 controller source, and old-fourths adapter. The old-fourths adapter consumes the completed public `owned124_openings` package. The owned/early controller theorem label is corrected to `FiveCube.CounterDefense.two_endpoint_nonloss_of_books`. Normalized certificate bytes and all proof algorithms stay unchanged. The inert canonical root initializer is installed before the first replay.

## Recovery outputs

Each newly transformed text file and each freshly completed receipt is emitted as a one-line `FIVECUBE_CANONICAL_FILE` JSON record containing `path`, UTF-8 `content`, `bytes`, `sha256`, and `git_blob`. Unchanged inputs retain their original Git blob IDs in the plan and selected-file manifest. The complete log records are suitable for root-owned publication; the script does not publish.

The target's `.third31_recovery/` directory holds the authenticated plan, per-gate logs, state, and `selected_files.json`. Preserve that directory and the new canonical package as CI artifacts. A failed gate cannot leave a new default completed receipt installed: any such file is quarantined outside the package. Later failures do not discard earlier successful receipts. The final administrative manifest is marked complete only when all 20 gates passed and every exact pin still matches.

The recovery helper itself is outside all strategy proof inputs. Its preparation result is not a source theorem. The authoritative completion evidence is each new verifier receipt.
