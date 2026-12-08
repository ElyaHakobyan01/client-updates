# client-updates

Weekly client update tool (infrastructure showcase project).

## Layout

```
client-updates/
  app/main.py            FastAPI service
  tests/test_health.py   Basic test
  Dockerfile             Container image (non-root)
  requirements.txt
  infra/main.tf          Terraform (provider, VPC; more modules later)
  .github/workflows/     Pipelines (added in weeks 2 and 4)
```

## Run locally

```
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
pytest
uvicorn app.main:app --reload
curl localhost:8000/health
```

## Docker

```
docker build -t client-updates .
docker run -p 8000:8000 client-updates
```

## Terraform (week 1)

```
cd infra
terraform init
terraform plan
terraform apply
terraform destroy   # when you stop for the day
```

Before enabling the S3 backend in `main.tf`, create a state bucket manually
(versioning on, public access blocked) and put its name in the backend block.

## Rules

- Set an AWS budget alert before creating anything.
- No secrets in git. Use Secrets Manager or SSM Parameter Store.
- Tear down NAT gateways, load balancers and clusters when not in use.
