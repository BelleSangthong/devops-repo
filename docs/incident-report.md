# Incident report

## Timeline

December 8, 2026, Central European Time (CET).

- 22:38:02 – A push to `main` with commit `9766826` triggered the **Deploy Container Apps** workflow. The build and test job passed.
- 22:39:39 – GitHub Actions marked the **Deploy the Infrastructure and the App** step as failed. Bicep reported error `BCP427`. [Failed run](https://github.com/BelleSangthong/devops-repo/actions/runs/48167409533)
- 22:42:25 – A new run started for commit `3b626a6`, which passed the missing environment variable to the deployment step.
- 22:44:25 – The run with the fix completed successfully. [Successful run](https://github.com/BelleSangthong/devops-repo/actions/runs/48168215220)

The first run stopped the deployment of the new version. Any impact on users is unknown.

## Cause

The deployment command read `infra/container-apps.bicepparam`, which required the `ALERT_EMAIL` environment variable and had no default for it. The workflow did not pass the variable to the deployment step. The build and test job passed, so the configuration error surfaced when Bicep read the parameter file. The command exited with code 1.

```text
Error BCP427: Environment variable "ALERT_EMAIL" does not exist and there's no default value set.
```

## What I am doing about it

- **Done.** Commit [`3b626a6`](https://github.com/BelleSangthong/devops-repo/commit/3b626a63838ae9ae5bd8e7f795a9891aa4adba21) mapped the GitHub Actions variable `${{ vars.ALERT_EMAIL }}` to the `ALERT_EMAIL` environment variable in the deployment step. The successful run for that commit verified that the deployment completed.
- **Planned for the next workflow change.** Add a check before building and pushing the container image. If `ALERT_EMAIL` is empty, the job should stop with an error that names the variable. Verify that the check fails with an empty value and passes with a value set.

## AI support

I asked AI to help choose a failed run, interpret the Bicep error, and compile the timeline. AI helped identify the commit containing the fix and the successful run for that same commit. I checked the conclusion against the error message, the workflow change, and the run results.

- The first command AI used to find the failed step produced a filter error in PowerShell. Reading the run details as JSON confirmed which step had failed.
