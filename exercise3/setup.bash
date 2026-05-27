#!/usr/bin/env bash

set -eup pipefail

ensure_requirements() {
  if ! command -v "$1" >/dev/null 2>&1; then
    printf 'ERR: %s is not installed\n' "$1"
    return 1
  fi
  return 0
}

check_requirements() {
  local missing
  missing=1
  for req in "$@"; do
    if ! ensure_requirements "$req"; then
      missing=0
    fi
  done

  if [[ $missing -eq 0 ]]; then
    return 1
  fi
  return 0
}

check_requirements docker minikube kubectl

ARCH=$(docker version -f "{{.Client.Arch}}")
# amd64
# arm64

if [[ "$ARCH" != "amd64" && "$ARCH" != "arm64" ]]; then
  printf 'ERR: %s is unsupported\n' "$ARCH"
  exit 1
fi

docker build --build-arg TARGETARCH="$ARCH" -t app .

minikube image load app:latest

kubectl apply -f deployment.yaml

kubectl apply -f service.yaml

kubectl port-forward svc/rest-svc 8080:8080
