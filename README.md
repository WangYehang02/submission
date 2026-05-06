# FMGAD

PyTorch implementation of **FMGAD** (flow matching for graph anomaly detection). This repository is **supplementary code for anonymous review**.

## Requirements

The released training and evaluation path **expects a CUDA-enabled GPU** (`main_train.py` and `model.py` call `.cuda()`). CPU execution is not supported in this artifact without code changes.

**Tested stack (reported results):** Python **3.8**, PyTorch **2.4.1+cu121**, PyTorch Geometric **2.6.1**, and PyGOD **1.1.0**. See [`requirements-tested.txt`](requirements-tested.txt) for pinned versions and install notes.

**Dependency compatibility note:** PyTorch **2.6+** may fail when loading some PyGOD serialized datasets because `torch.load` changed its default `weights_only` behavior upstream. This is an ecosystem/version interaction, not a claim about correctness of this codebase. **To reproduce the paper tables, use the tested environment above** (or another stack where PyGOD dataset loads succeed).

## Install

1. Install **PyTorch** for your CUDA setup: [https://pytorch.org/get-started/locally/](https://pytorch.org/get-started/locally/)
2. Install **PyTorch Geometric** matching your Torch/CUDA build: [https://pytorch-geometric.readthedocs.io/en/latest/notes/installation.html](https://pytorch-geometric.readthedocs.io/en/latest/notes/installation.html)
3. Install Python dependencies.

For **table reproduction**, follow pins and ordering in [`requirements-tested.txt`](requirements-tested.txt) (install CUDA 12.1 PyTorch wheels from the official command line before the remaining pins if plain `pip` cannot resolve `torch==2.4.1+cu121`).

For a **broad / exploratory** install:

```bash
pip install -r requirements.txt
```

Reproduction **does not** require `pip install -e .`. An optional `pyproject.toml` exists for a minimal `src/fmgad` package marker only; the training entrypoints import modules from the repository root.

Python **3.8+** is supported; **3.8 with the tested torch/pyg/pygod pins** is what we used for the reported numbers.

## Single run

```bash
python scripts/run_single.py --dataset books --seed 42 --device 0
```

Optional JSON output:

```bash
python scripts/run_single.py --dataset books --seed 42 --device 0 --result-file results/example_books_seed42.json
```

## Full protocol: five datasets × five seeds

```bash
python scripts/run_all_5seeds.py --datasets books,disney,enron,reddit,weibo --seeds 42,0,1,2,3 --gpus 0,1,2,3,4,5,6,7 --max-workers 8 --output-dir results/main_runs
```

## Aggregate results

```bash
python scripts/aggregate_results.py --input results/main_runs --output results/main_table.csv
```

## Ablations (optional)

```bash
python scripts/run_ablation.py --help
```

## Label usage / fairness

Ground-truth anomaly labels are used **only after anomaly scores are fully computed**, solely for metric computation (AUROC, AP, etc.). They are **not** used for training objectives, polarity calibration, adapter selection, or checkpoint selection. See [`docs/FAIRNESS.md`](docs/FAIRNESS.md).

## Outputs and checkpoints

- Result JSON files: paths you pass to `--result-file` or the directories given to batch scripts (e.g. `results/main_runs/`).
- Model checkpoints: under `$FMGAD_MODEL_ROOT/<dataset>/full_batch/` when the environment variable is set; otherwise see `model.py` (`FMGAD_MODEL_ROOT` defaults to `./models` relative to the process working directory). The reviewer-facing wrappers (`scripts/run_single.py`, `scripts/run_all_5seeds.py`, `scripts/run_ablation.py`) set **`FMGAD_MODEL_ROOT` to `<repo>/outputs/models` when it is unset**, so fresh runs keep weights under `outputs/models/` without editing code.

Further detail: [`docs/REPRODUCIBILITY.md`](docs/REPRODUCIBILITY.md).

## Layout (reviewer path)

| Path | Role |
|------|------|
| `configs/*.yaml` | Fixed per-dataset hyperparameters for the five PyGOD benchmarks. |
| `main_train.py` | Training and evaluation entrypoint. |
| `scripts/run_single.py` | One dataset, one seed. |
| `scripts/run_all_5seeds.py` | Parallel driver for multi-seed tables. |
| `scripts/aggregate_results.py` | CSV aggregation across seeds. |
| `scripts/run_ablation.py` | Ablation protocol. |

Non-essential material: `scripts/dev/`, `docs/internal/` (exclude from the anonymous ZIP; see `SUBMISSION_CHECKLIST.md`). Optional packager: `scripts/make_submission_zip.sh`.

## License

See `LICENSE`.
