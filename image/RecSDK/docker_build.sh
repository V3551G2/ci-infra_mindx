#!/usr/bin/bash
# Build IndexSDK CI Docker images.
#

set -ex

tag="${1:?Usage: $0 <TAG>}"
shift

supplement=""
case "$tag" in
  recsdk-rec-v1-aarch64)
    ARCH=aarch64
    supplement=_rec_v1
    ;;
  recsdk-rec-v2-x86_64)
    ARCH=x86_64
    supplement=_rec_v2
    ;;
  recsdk-tf-v1-aarch64)
    ARCH=aarch64
    supplement=_tf_v1
    ;;
  recsdk-tf-v2-aarch64)
    ARCH=aarch64
    supplement=_tf_v2
    ;;
  recsdk-add-on-x86_64)
    ARCH=x86_64
    supplement=_addon
    ;;
  recsdk-ops-a5-x86_64)
    ARCH=x86_64
    supplement=_ops_a5
    ;;
  recsdk-ut_python-x86_64)
    ARCH=x86_64
    supplement=_ut_python
    ;;
  recsdk-ut_cpp-x86_64)
    ARCH=x86_64
    supplement=_ut_cpp
    ;;   
  recsdk-ut_torchrec-x86_64)
    ARCH=x86_64
    supplement=_ut_torchrec
    ;;
  recsdk-presmoke_tf-aarch64)
    ARCH=aarch64
    supplement=_presmoke_tf
    ;;
  recsdk-presmoke_torchrec-aarch64)
    ARCH=aarch64
    supplement=_presmoke_torchrec
    ;;
  *)
    echo "Unknown tag: ${tag}"
    exit 1
    ;;
esac

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
DOCKERFILE="${SCRIPT_DIR}/Dockerfile${supplement}.${ARCH}"
echo "===DOCKERFILE: ${DOCKERFILE}"

if [[ ! -f "${DOCKERFILE}" ]]; then
  echo "Dockerfile not found: ${DOCKERFILE}"
  exit 1
fi

# BUILD_ARGS=(
#   --build-arg PYTORCH_VERSION="${PYTORCH_VERSION}"
# )
# if [[ -n "${CANN_CHIP:-}" ]]; then
#   BUILD_ARGS+=(--build-arg CANN_CHIP="${CANN_CHIP}")
# fi
# if [[ -n "${PYTHON_VERSION:-}" ]]; then
#   BUILD_ARGS+=(--build-arg PYTHON_VERSION="${PYTHON_VERSION}")
# fi

TIMESTAMP="${TIMESTAMP:-$(TZ=Asia/Shanghai date +%Y%m%d%H%M)}"
IMAGE_TAG="${tag}-${TIMESTAMP}"

echo "Building ${IMAGE_TAG} ..."
echo "  Dockerfile: ${DOCKERFILE}"
# echo "  PyTorch:    ${PYTORCH_VERSION}"
# echo "  Version:    ${VERSION_DIR}"
# [[ -n "${PYTHON_VERSION:-}" ]] && echo "  Python:     ${PYTHON_VERSION}"
# [[ -n "${CANN_CHIP:-}" ]] && echo "  CANN chip:  ${CANN_CHIP}"

docker build \
  -f "${DOCKERFILE}" \
  -t "${IMAGE_TAG}" \
  "${BUILD_ARGS[@]}" \
  "${SCRIPT_DIR}"

echo "Image built: ${IMAGE_TAG}"