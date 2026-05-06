# FMGAD: label usage and evaluation protocol

This document summarizes how **ground-truth anomaly labels** are used in the released code.

## Training, inference, and score calibration

- The model is trained with an **unsupervised** reconstruction / flow-matching objective on node features and graph structure.
- The polarity adapter supported for reported runs is `universal_no_y` (strict label-free graph/attribute proxy signals) or `none` for ablations. **Labels are not used** for checkpoint selection, timestep selection, polarity decisions, or adapter selection.
- Labels **do not** enter the loss used for optimization.

## Where labels appear

- **Evaluation only:** after anomaly scores are **finalized** (post-processing such as optional smoothing and polarity calibration), metrics including AUROC and Average Precision are computed with standard `eval_*` helpers that take a binary label vector. This matches common unsupervised anomaly-detection evaluation on benchmarks where labels are held out until scoring is complete.

## Hyperparameters

- Per-dataset YAML files under `configs/` (`books.yaml`, `disney.yaml`, …) contain **fixed** hyperparameters for the five-seed evaluation protocol in the supplement. They are **not** tuned by automated search inside this artifact.

## Ablation scripts

- `scripts/run_ablation.py` implements paper ablations by overriding a small set of YAML fields; it does not use labels for any decision, only for the same **final** metric computation as `main_train.py`.
