# Local Development Setup

## Prerequisites
- Python 3.12 or compatible version.
- JupyterLab / Jupyter Notebook.
- The nine source CSV files in `data/raw/`.

## Install dependencies
From the project root, create a virtual environment and install `requirements.txt`. The local virtual environment is not included in this archive.

## Notebook
Open `notebooks/01_data_profiling.ipynb` and run the cells from top to bottom. The notebook uses relative paths:
- Input: `data/raw/`
- Output: `data/processed/orders_prepared.csv`

## Reproducibility note
The notebook outputs and execution counters were cleared in this handoff copy. Re-run it to regenerate outputs in your own environment.
