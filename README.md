# SteadyDancer RunPod ComfyUI Template

RunPod Community Cloud template for the SteadyDancer pose-transfer workflow.

The Docker image bakes ComfyUI custom nodes and compatibility nodes. Large model files are downloaded at pod startup into `/workspace/comfyui/models`. If `/workspace` is backed by a RunPod volume, later pod launches skip files that already exist.

## Container Image

After GitHub Actions finishes, use this image in RunPod:

```text
ghcr.io/grawthings-beep/steadydancer-runpod:cuda12.8
```

## Included Workflow

The startup script copies the workflow here:

```text
/workspace/comfyui/workflows/steadydancer_pose_transfer.json
```

Open that JSON from the ComfyUI workflow loader.

## Recommended Storage

Use at least:

```text
Container disk: 40 GB
Volume disk: 120 GB or more
Volume mount path: /workspace
```

The SteadyDancer model is about 16 GB. UMT5, CLIP Vision, VAE, LoRA, YOLO, and ViTPose add more large files.

## RunPod Template

```text
Type: Pod
Compute: Nvidia GPU
HTTP port: 8188
Container disk: 40 GB
Volume disk: 120 GB or more
Volume mount path: /workspace
```

Paste `runpod-template.env.example` into the RunPod Environment Variables Raw Editor.

## Model Locations

The workflow expects these exact filenames:

```text
models/diffusion_models/SteadyDancer/Wan21_SteadyDancer_fp8_e4m3fn_scaled_KJ.safetensors
models/vae/Wan2.1_VAE.pth
models/text_encoders/umt5-xxl-enc-bf16.safetensors
models/clip_vision/clip_vision_h.safetensors
models/loras/lightx2v_I2V_14B_480p_cfg_step_distill_rank128_bf16.safetensors
models/detection/yolov10m.onnx
models/detection/vitpose-l-wholebody.onnx
```
