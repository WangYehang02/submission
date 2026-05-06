# Anonymous supplementary ZIP checklist

Use this list when packing code for anonymous review. Goal: include everything needed to reproduce main tables and ablations, and exclude development-only material that is easy to misread as part of the reported protocol.

## Include (final ZIP contents)

- **Source files** at repository root required to train and evaluate: e.g. `main_train.py`, `model.py`, `utils.py`, `flow_matching_model.py`, `FMloss.py`, `encoder.py`, `auto_encoder.py`.
- **`configs/`** — all YAML files for main experiments (and templates if desired).
- **`scripts/`** required for main experiments and ablations: `run_single.py`, `run_all_5seeds.py`, `aggregate_results.py`, `run_ablation.py`, `README.md`, and optionally **`make_submission_zip.sh`** (packaging helper only).
- **`docs/FAIRNESS.md`**, **`docs/REPRODUCIBILITY.md`**.
- **`README.md`**, this file (`SUBMISSION_CHECKLIST.md`).
- **`requirements.txt`** (broad dependency list).
- **`requirements-tested.txt`** (paper-tested pins and PyTorch install notes).
- **`LICENSE`**.
- Optional: `pyproject.toml`, `src/fmgad/__init__.py`, `.gitignore`, `Makefile` — only if you want them in the bundle; not required to run experiments.

## Exclude

- **`.git/`**
- **`results/`**, **`models/`**, **`outputs/`** — run artifacts and checkpoints
- **`docs/internal/`** — audits and internal notes; not required for metrics
- **`scripts/dev/`** — auxiliary grids, plots, smoke tests; not part of the documented reviewer path
- **`__pycache__/`** (all)
- Any **local logs** or **checkpoints** not covered above (e.g. stray `*.log`, `*.pt`, `*.pth`)

## Automated zip (Unix)

From the repository root (requires `bash`, `find`, `zip`):

```bash
bash scripts/make_submission_zip.sh
```

Produces **`anonymous_fmgad_supplementary.zip`** in the repo root, applying the exclusions above (including `*.pt`, `*.pth`, `*.log`). Review the archive before upload.

## Environment variables (optional overrides)

- `FMGAD_MODEL_ROOT`: checkpoint root (batch scripts default to `<repo>/outputs/models` when unset).
- Other debugging flags documented in code (e.g. polarity diagnostics) should remain off for the reported protocol.

## Pre-flight grep (host machine)

Before uploading, run the keyword scan suggested in the paper checklist (personal paths, institution strings, etc.) over the **exact tree you will zip**.
