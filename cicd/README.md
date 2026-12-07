# CI/CD with GitHub Actions

This module covers Continuous Integration and Continuous Delivery/Deployment using GitHub Actions. I built two pipelines: one that builds a Docker image, tests that the app inside it works and pushes it to Docker Hub, and one that lints and validates my Terraform code.

## Tasks

| Task | Type | What it does | Workflow |
|---|---|---|---|
| [Task 1](./task-1) | CI | Lints and validates Terraform | [terraform-lint.yml](../.github/workflows/terraform-lint.yml) |
| [Task 2](./task-2) | CI + CD | Builds, tests and pushes a Docker image | [docker-test-push.yml](../.github/workflows/docker-test-push.yml) |

## Key concepts

- **Workflow location:** GitHub only runs workflow files stored in `.github/workflows/` at the root of the repo. A `.github` folder anywhere else is ignored.
- **Jobs vs steps:** steps in a job run in order on the same runner and share its files. Each job gets its own fresh runner, so jobs share nothing unless you pass data between them explicitly.
- **Matrix builds:** a matrix runs the same job several times in parallel with different values, such as Python versions or Terraform folders. Setting `fail-fast: false` in the `strategy` block stops one failing job from cancelling the others.
- **Secrets vs variables:** secrets hold sensitive values like access tokens and are masked in logs. Variables hold non sensitive config like a username. Both are set in the repo settings and read with `secrets.NAME` and `vars.NAME`.
- **CI vs CD:** CI builds and tests every change automatically. Continuous delivery produces a ready to deploy artifact, such as an image in a registry. Continuous deployment goes further and releases it to a live environment automatically.

## Lessons from the whole module

- **Workflow in the wrong folder:** my first pipeline never ran because `.github/workflows` was inside the `cicd` folder rather than at the repo root.
- **Outdated tutorials:** several videos used old action versions such as `actions/checkout@v2`. Now I check each action's GitHub repo for the current version before using it.
- **Globs in path settings:** `**` works in `paths:` filters, which match files, but not in `context` or `working-directory`, which need one real folder path.
- **A green pipeline isn't always a real pass:** my Terraform pipeline first passed while running in a folder with no `.tf` files. I now check the logs to confirm each step actually ran against my code.

## What I'd do next

- Deploy the Docker image to AWS so the pipeline covers continuous deployment, not just delivery
- Use OIDC to authenticate to AWS instead of storing long lived access keys as secrets
- Add `pull_request` triggers so checks run before code is merged into main
- Tag images with the commit SHA so every build can be traced and rolled back