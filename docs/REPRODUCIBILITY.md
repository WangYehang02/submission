# Reproducibility (exact commands)

Environment: **CUDA-capable GPU** (the released code uses `.cuda()`).

**Reported results were tested with** Python **3.8**, PyTorch **2.4.1+cu121**, PyTorch Geometric **2.6.1**, and PyGOD **1.1.0**. Pin file: [`requirements-tested.txt`](../requirements-tested.txt).

**Dependency compatibility note:** PyTorch **2.6+** may fail when loading some PyGOD serialized datasets because `torch.load` changed its default `weights_only` behavior upstream. That is a known stack interaction between libraries. **To reproduce the paper tables, use the tested environment** (or ensure your PyTorch/PyGOD combination loads bundled datasets successfully).

Install PyTorch for CUDA 12.1 from [pytorch.org](https://pytorch.org/get-started/locally/), then PyTorch Geometric wheels for your Torch/CUDA build ([PyG installation](https://pytorch-geometric.readthedocs.io/en/latest/notes/installation.html)), then remaining pins from `requirements-tested.txt` as described in that file’s header comments.

For a broader dependency set (not guaranteed to match tables):

```bash
cd /path/to/fmgad-repo
pip install -r requirements.txt
```

Use `pip install -r requirements.txt` only for exploratory setups; editable installs are optional and not required for the commands below.

## Single dataset / single seed

```bash
python scripts/run_single.py --dataset books --seed 42 --device 0
```

Optional JSON output:

```bash
python scripts/run_single.py --dataset books --seed 42 --device 0 --result-file results/example_books_seed42.json
```

## Five datasets × five seeds (main table)

Uses `configs/{dataset}.yaml` and parallel workers (adjust GPUs to your machine):

```bash
python scripts/run_all_5seeds.py --datasets books,disney,enron,reddit,weibo --seeds 42,0,1,2,3 --gpus 0,1,2,3,4,5,6,7 --max-workers 8 --output-dir results/main_runs
```

When `FMGAD_MODEL_ROOT` is **not** set in the environment, this driver (and `run_single.py` / `run_ablation.py`) defaults it to `<repo>/outputs/models` so checkpoints stay inside the clone.

## Aggregate CSV

```bash
python scripts/aggregate_results.py --input results/main_runs --output results/main_table.csv
```

This writes `results/main_table.csv` and `results/main_table_summary_by_dataset.csv` (mean ± sample stdev of AUROC/AP **across seeds** per dataset).

## Ablations (optional)

```bash
python scripts/run_ablation.py --help
```

## Determinism (optional)

```bash
python scripts/run_single.py --dataset enron --seed 42 --device 0 --deterministic
```
