#!/usr/bin/env bash
set -Eeuo pipefail

source /opt/runpod-steadydancer/scripts/common.sh

COMFYUI_DIR="$(find_comfyui_dir)" || {
  echo "ERROR: could not find ComfyUI main.py. Set COMFYUI_DIR explicitly." >&2
  exit 2
}

PYTHON_BIN="$(find_python_bin)" || {
  echo "ERROR: neither python nor python3 was found in PATH." >&2
  exit 2
}

CUSTOM_NODES_DIR="${COMFYUI_DIR}/custom_nodes"
mkdir -p "${CUSTOM_NODES_DIR}"

while IFS='|' read -r name url ref; do
  [[ -z "${name}" || "${name}" =~ ^# ]] && continue
  target="${CUSTOM_NODES_DIR}/${name}"

  if [[ ! -d "${target}/.git" ]]; then
    echo "Installing custom node ${name}"
    git clone --depth 1 "${url}" "${target}"
  else
    echo "Custom node ${name} already exists"
  fi

  if [[ -n "${ref:-}" ]]; then
    git -C "${target}" fetch --depth 1 origin "${ref}"
    git -C "${target}" checkout FETCH_HEAD
  fi

  if [[ -f "${target}/requirements.txt" ]]; then
    echo "Installing Python requirements for ${name}"
    "${PYTHON_BIN}" -m pip install -r "${target}/requirements.txt"
  fi

  if [[ -f "${target}/pyproject.toml" ]]; then
    echo "Installing package ${name}"
    "${PYTHON_BIN}" -m pip install -e "${target}" || true
  fi
done < /opt/runpod-steadydancer/custom_nodes.txt

if [[ -d /opt/runpod-steadydancer/compat_nodes/RunPodSteadyDancerCompat ]]; then
  rm -rf "${CUSTOM_NODES_DIR}/RunPodSteadyDancerCompat"
  cp -a /opt/runpod-steadydancer/compat_nodes/RunPodSteadyDancerCompat "${CUSTOM_NODES_DIR}/RunPodSteadyDancerCompat"
fi

"${PYTHON_BIN}" -m pip uninstall -y onnxruntime || true
"${PYTHON_BIN}" -m pip install --upgrade onnxruntime-gpu
