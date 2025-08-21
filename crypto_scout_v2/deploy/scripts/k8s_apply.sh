#!/usr/bin/env bash
set -euo pipefail
# Usage: ./k8s_apply.sh <frontend-image> <backend-image>
FE_IMAGE="${1:-IMAGE_FRONTEND}"
BE_IMAGE="${2:-IMAGE_BACKEND}"

kubectl apply -f deploy/k8s/namespace.yaml

sed "s#IMAGE_FRONTEND#${FE_IMAGE}#g" deploy/k8s/deployment-frontend.yaml | kubectl apply -f -
sed "s#IMAGE_BACKEND#${BE_IMAGE}#g" deploy/k8s/deployment-backend.yaml | kubectl apply -f -

kubectl apply -f deploy/k8s/service-frontend.yaml
kubectl apply -f deploy/k8s/service-backend.yaml
kubectl apply -f deploy/k8s/ingress.yaml
