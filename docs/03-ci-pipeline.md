# CI pipeline

## What the scripts do

- [`build.sh`](../scripts/build.sh) runs ShellCheck on the shell scripts when ShellCheck is installed, then installs Node.js dependencies with `npm ci`.
- [`test.sh`](../scripts/test.sh) runs Waypoint's test suite with `npm test`.

The [Build and Test Pipeline](../.github/workflows/build-test-pipeline.yml) runs both scripts on pull requests targeting `main`. Deployment workflows can also call it.

## The failure the pipeline caught

I deliberately removed `.gitignore` in a test pull request. At the time, the build script checked for required repository files. The build step reported `Missing: .gitignore` and failed, so the test step was skipped.

[Failed GitHub Actions run](https://github.com/BelleSangthong/devops-repo/actions/runs/40206899715)
