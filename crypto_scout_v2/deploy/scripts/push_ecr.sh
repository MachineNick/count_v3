#!/usr/bin/env bash
set -euo pipefail
# Usage: ./push_ecr.sh <aws-account-id> <region> <frontend-image-name> <backend-image-name> <tag>
ACCID="${1:-123456789012}"
REGION="${2:-ap-south-1}"
FE="${3:-crypto-scout-frontend}"
BE="${4:-crypto-scout-backend}"
TAG="${5:-latest}"

aws ecr get-login-password --region "$REGION" | docker login --username AWS --password-stdin "${ACCID}.dkr.ecr.${REGION}.amazonaws.com"

docker build -t ${ACCID}.dkr.ecr.${REGION}.amazonaws.com/${FE}:${TAG} ./frontend
docker push ${ACCID}.dkr.ecr.${REGION}.amazonaws.com/${FE}:${TAG}

docker build -t ${ACCID}.dkr.ecr.${REGION}.amazonaws.com/${BE}:${TAG} ./backend
docker push ${ACCID}.dkr.ecr.${REGION}.amazonaws.com/${BE}:${TAG}

echo "Pushed: ${FE}:${TAG} and ${BE}:${TAG} to ECR."
