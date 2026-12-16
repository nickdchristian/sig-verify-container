#!/usr/bin/env bash
set -euo pipefail

REPO="nickdchristian/sig-verify-container"
VERSION="${1:?Usage: $0 <image-version> (e.g. 0.1.0)}"
VERSION="${VERSION#v}"
IMAGE="ghcr.io/${REPO}:${VERSION}"

echo "==> 1. Verifying GitHub SLSA Build Provenance for ${IMAGE}..."
gh attestation verify "oci://${IMAGE}" \
  --repo "${REPO}" \
  --signer-workflow "${REPO}/.github/workflows/release.yml"

echo "==> 2. Verifying Cosign signature for ${IMAGE}..."
if command -v cosign >/dev/null 2>&1; then
  cosign verify "${IMAGE}" \
    --certificate-oidc-issuer "https://token.actions.githubusercontent.com" \
    --certificate-identity-regexp "^https://github\.com/${REPO}/\.github/workflows/release\.yml@"
else
  echo "cosign not installed locally; skipping cosign verify (install via: brew install cosign)"
fi

echo "SUCCESS: ${IMAGE} is authentic and signed by ${REPO}/release.yml"
