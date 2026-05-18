# GitHub Actions Demo

Demonstrates how to set up GitHub Actions to run automated tests for Python and R code.

## What's in this repo

| File | Description |
|------|-------------|
| `a5_q1.[py\|R]` | Sample code: a temperature conversion function |
| `test_a5_q1_[basic\|ext].[py\|R]` | Basic and extended tests |
| `github_workflows/python.yml` | Workflow template for Python (pytest) |
| `github_workflows/r.yml` | Workflow template for R (testthat) |

## How to activate a workflow

The workflow files in `github_workflows/` are templates. To activate them on GitHub:

1. On your repository page, click the **Actions** tab.
2. Either:
   - Click **"set up a workflow yourself"** and name the file `python.yml` or `r.yml`, **or**
   - Select an existing workflow from the list and click **"Edit"**.
3. Copy the contents from the matching file in `github_workflows/` and paste it into the editor (replacing any existing content).
4. Commit the file to a new branch, and create a Pull Request.

> **Note:** GitHub requires workflow files to live at `.github/workflows/`. Once you commit the file there, the workflow is active.

## What the workflow does

The workflow is triggered on every push to `main`, and on every Pull Request targeting `main`. It will:

- Install the required dependencies
- Run all tests
- Report pass or fail on the Actions tab

## Running tests locally

```bash
# Python
pytest

# R
Rscript -e 'testthat::test_dir(".")'
```