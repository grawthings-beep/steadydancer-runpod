# RunPod Steps

## 1. GitHub

Create a repository named:

```text
steadydancer-runpod
```

Push this folder to GitHub. The included GitHub Action builds:

```text
ghcr.io/grawthings-beep/steadydancer-runpod:cuda12.8
```

## 2. RunPod Secret

Create a RunPod Secret named:

```text
HF_TOKEN
```

Use your Hugging Face token as the secret value. Public files may work without it, but using a token is safer for large downloads and rate limits.

## 3. Template Settings

```text
Name: steadydancer-runpod
Type: Pod
Compute type: Nvidia GPU
Container image: ghcr.io/grawthings-beep/steadydancer-runpod:cuda12.8
Container disk: 40 GB
Volume disk: 120 GB or more
Volume mount path: /workspace
HTTP ports: ComfyUI / 8188
```

## 4. Environment Variables

Paste this into the Raw Editor:

```text
PORT=8188
LISTEN=0.0.0.0
WORKSPACE_DIR=/workspace/comfyui
MODEL_ROOT=/workspace/comfyui
DOWNLOAD_MODELS=1
RUN_DEP_CHECK=0
HF_TOKEN={{ RUNPOD_SECRET_HF_TOKEN }}
ARIA2_CONNECTIONS=16
ARIA2_SPLITS=16
COMFYUI_ARGS=--reserve-vram 4
```

## 5. Launch

The first startup downloads a lot of data. Later startups skip existing files if the same `/workspace` volume is mounted.

After launch, open this workflow:

```text
/workspace/comfyui/workflows/steadydancer_pose_transfer.json
```
