# Crypto Scout V2 (Full Pack)

This archive contains a minimal **frontend (React)**, **backend (Node/Express)**, and a **deploy/** folder with Docker, Kubernetes, scripts, and GitHub Actions.

## Local Dev
```bash
# terminal 1
cd crypto_scout_v2/backend && npm i && npm start

# terminal 2
cd crypto_scout_v2/frontend && npm i && npm start
```

## Docker Compose (local)
```bash
cd crypto_scout_v2/deploy
docker compose up --build
```

## Build & Push to ECR
```bash
cd crypto_scout_v2
./deploy/scripts/push_ecr.sh <aws-account-id> <region> <fe-name> <be-name> <tag>
```

## Deploy to Kubernetes
```bash
cd crypto_scout_v2
./deploy/scripts/k8s_apply.sh <FE_IMAGE> <BE_IMAGE>
```

## GitHub Actions
- Add repository secrets:
  - `AWS_REGION`, `AWS_ROLE_TO_ASSUME`, `ECR_FRONTEND`, `ECR_BACKEND`
  - `K8S_CLUSTER_NAME`, `K8S_CLUSTER_REGION`
  - `FRONTEND_HOSTNAME`, `BACKEND_HOSTNAME`
- Push to `main` → CI builds, pushes to ECR, and deploys.
