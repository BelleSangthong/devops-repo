# Waypoint

Waypoint is a URL shortener built with Node.js, Express, and SQLite. It creates short links, redirects visitors to the original URL, and tracks clicks. This repository uses the app to demonstrate automated testing, Azure deployments, and incident response as part of a DevOps course project.

## Run locally

Requires Node.js 24 or later.

```bash
npm ci
npm start
```

Open [http://localhost:3000/health](http://localhost:3000/health) to check that the app is running. It uses a local SQLite database by default.

Run the tests with `npm test`. See [Waypoint application notes](WAYPOINT.md) for API examples and configuration.

## Build and deployment

- **GitHub Actions** runs automated tests and deploys to Azure App Service and Azure Container Apps. Deployment smoke tests check `/health` for the expected commit SHA.
- **Azure Bicep** defines the infrastructure. Deployment workflows authenticate to Azure using OpenID Connect (OIDC).
- **Docker and Azure Container Registry** package and store the image used by Azure Container Apps.
- **Azure Monitor and Log Analytics** collect App Service logs and support alerting on server errors.

## Project documentation

- [Delivery analysis](docs/01-delivery-analysis.md)
- [Branching strategy](docs/02-branching-strategy.md)
- [CI pipeline](docs/03-ci-pipeline.md)
- [Runbook](docs/runbook.md)
- [Incident report](docs/incident-report.md)
