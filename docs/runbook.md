# Runbook

Waypoint is a URL shortener running on Azure App Service as `app-waypoint-belle`, in the `BelleSangthong` resource group. The public endpoint is [app-waypoint-belle.azurewebsites.net](https://app-waypoint-belle.azurewebsites.net). This runbook covers the App Service deployment.

## Deploy

1. Merge the reviewed change into `main`. In GitHub, open **Actions → Infra and Deploy Pipeline → Run workflow**, select `main`, and start the run. The current workflow is manually triggered.
2. Open the run and confirm that **Infrastructure**, **Build and Test**, and **Deploy** succeed. The deployment smoke test checks that `/health` returns HTTP 200 and contains the commit SHA for that run.
3. Open [`/health`](https://app-waypoint-belle.azurewebsites.net/health) and compare the `commit` field with the SHA shown in GitHub Actions. If a run fails, open the first failed step and check whether it reached deployment before deciding to roll back.

## Roll back

1. In GitHub Actions, identify the change that introduced the problem and record the commit from the last successful deployment before it.
2. Revert the faulty change through a pull request to `main`. After it merges, run **Infra and Deploy Pipeline** on `main` to deploy the restored code.
3. Verify that **Run the Smoke Test** passes and that [`/health`](https://app-waypoint-belle.azurewebsites.net/health) returns HTTP 200. Its `commit` field should show the new revert commit, which contains the restored code.

## Logs

- **Live application logs:** In the Azure portal, open **App Services → app-waypoint-belle → Log stream**.
- **Historical logs:** In the Azure portal, open **Log Analytics workspaces → log-waypoint-belle → Logs**. Use `AppServiceConsoleLogs` for application output and `AppServiceHTTPLogs` for HTTP requests.
- **Deployment logs:** In GitHub, open **Actions**, select the run, then expand the job and step you want to inspect.

## Last tested

2026-12-09: A manual **Infra and Deploy Pipeline** run deployed commit `9fb4fb3`. The App Service deployment and the smoke test passed. [GitHub Actions run](https://github.com/BelleSangthong/devops-repo/actions/runs/48287143462)

## Evidence

On 2026-11-15, a push to `main` automatically built, tested, and deployed commit `517d4e5` to App Service. Its smoke test passed. The next deployment, for commit `69b9396`, failed its smoke test. [Successful automatic deployment](https://github.com/BelleSangthong/devops-repo/actions/runs/43749644106) · [Failed smoke test](https://github.com/BelleSangthong/devops-repo/actions/runs/43752588753)

2026-11-15: Commit `32e250a` reverted the change that reported health from the environment. The App Service workflow at the time deployed the revert on push to `main`. Its smoke test received HTTP 200 from `/health` on attempt 2 and checked for the revert commit SHA. [Rollback run](https://github.com/BelleSangthong/devops-repo/actions/runs/43754177389)

See also the [incident report](incident-report.md) for a separate Container Apps deployment failure and its fix.

## Why it is built this way

- **Bicep** records the Azure configuration in version control. Reapplying the template makes the declared settings reproducible across deployments and reduces configuration drift.
- **OIDC** lets GitHub Actions obtain short-lived Azure credentials. There is no long-lived Azure client secret to store or rotate in GitHub.
- **The smoke test checks the commit SHA** as well as HTTP 200. A healthy response from the previous release cannot make the new deployment pass the check.
