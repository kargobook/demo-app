#!/usr/bin/env bash
# build-and-push.sh — Build and push demo-app images to a container registry.
#
# Usage:
#   GITHUB_ORG=my-org bash build-and-push.sh
#
# Prerequisites: docker (logged in to ghcr.io)
#
# To log in to GHCR:
#   echo $GITHUB_TOKEN | docker login ghcr.io -u YOUR_USERNAME --password-stdin

set -euo pipefail

GITHUB_ORG="${GITHUB_ORG:-}"

if [[ -z "$GITHUB_ORG" ]]; then
  echo "ERROR: Set GITHUB_ORG before running this script."
  echo "  export GITHUB_ORG=your-github-org"
  echo "  bash build-and-push.sh"
  exit 1
fi

IMAGE="ghcr.io/${GITHUB_ORG}/demo-app"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Building and pushing: ${IMAGE}"
echo ""

for VERSION in 1.0.0 1.1.0; do
  echo "── Building ${IMAGE}:${VERSION} ──"
  docker build \
    --build-arg VERSION="${VERSION}" \
    --platform linux/amd64 \
    -t "${IMAGE}:${VERSION}" \
    "${SCRIPT_DIR}"
  echo "── Pushing ${IMAGE}:${VERSION} ──"
  docker push "${IMAGE}:${VERSION}"
  echo ""
done

echo "Done."
echo "  ${IMAGE}:1.0.0"
echo "  ${IMAGE}:1.1.0"
echo ""
echo "Make the packages public at:"
echo "  https://github.com/orgs/${GITHUB_ORG}/packages"
echo "  (or: https://github.com/${GITHUB_ORG}?tab=packages)"
