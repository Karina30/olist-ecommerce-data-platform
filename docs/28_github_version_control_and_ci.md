# GitHub Version Control and CI Automation

## Purpose

The repository is designed to host sanitized project code, SQL, documentation and diagrams. GitHub Actions runs the local Python unit-test suite on pushes and pull requests to `main` and `master`.

## CI workflow

Workflow file: `.github/workflows/python-tests.yml`

1. Check out the repository.
2. Set up Python 3.12.
3. Install dependencies from `requirements.txt`.
4. Run `python -m unittest discover -s tests -v`.

## Scope and limitations

The workflow tests Python helper functions using synthetic data. It does not connect to GCP, deploy BigQuery resources, execute the 40-task BigQuery pipeline, or publish Looker Studio. No service-account credentials are required for this workflow.

## Publication checklist

- Exclude raw and processed data, credentials, `.env` files and private screenshots.
- Review the GCP project identifier and remove or generalize it if employer policy requires.
- Confirm all public documentation and screenshots are approved for sharing.
- Add a license only after deciding the intended reuse terms.
- Verify the Actions run succeeds after upload or replacement.
- Review the staged files and repository history; `.gitignore` does not untrack files already committed.
