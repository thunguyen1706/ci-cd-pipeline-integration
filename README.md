# CI/CD Pipeline Integration

A push starts GitHub Actions. The Ubuntu runner builds a custom Nginx image, uses Terraform to launch the Docker container, verifies HTTP 200 and the expected page, and then destroys the container. All steps use the same runner-local Docker daemon.

## Run locally

Use Bash, Docker, Terraform 1.10.x, and curl. Run from the repository root.

```bash
export TF_VAR_image_id="$(docker build --quiet --tag pipeline-demo:local .)"
terraform -chdir=infra init
terraform -chdir=infra validate
terraform -chdir=infra apply -auto-approve
bash scripts/verify.sh "$(terraform -chdir=infra output -raw app_url)"
terraform -chdir=infra destroy -auto-approve
```

## Verify in GitHub

Open the push-triggered run on the **Actions** tab. Expand the image build, Terraform apply, and HTTP verification steps to see the results.
