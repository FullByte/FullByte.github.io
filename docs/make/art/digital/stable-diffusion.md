---
date: 2023-12-22
modified: 2024-04-30
description: Stable Diffusion web UI experiments and corrected NVIDIA/WSL installation notes.
tags:
- Making
- Art
---

# Stable Diffusion

The project [Stable Diffusion web UI](https://github.com/AUTOMATIC1111/stable-diffusion-webui) by [AUTOMATIC1111](https://github.com/AUTOMATIC1111) is a great way to start experimenting with Stable Diffusion. My original setup was a Windows 10 notebook with an NVIDIA GPU and Ubuntu 22.04 in WSL 2.

The captured output below is historical, not a current driver recommendation. Windows 10 has ended standard support; use a supported Windows/WSL setup and check the project's [installation requirements](https://github.com/AUTOMATIC1111/stable-diffusion-webui/wiki/Install-and-Run-on-NVidia-GPUs).

## NVIDIA Drivers {#nvidia-drivers}

Install the NVIDIA display driver **on Windows, not inside WSL**. WSL 2 exposes the Windows driver to Linux through `libcuda.so`; installing a Linux NVIDIA display driver can overwrite that integration. See [NVIDIA's CUDA on WSL guide](https://docs.nvidia.com/cuda/wsl-user-guide/index.html).

Check GPU access from the WSL terminal:

```bash
/usr/lib/wsl/lib/nvidia-smi
```

The `CUDA Version` shown by `nvidia-smi` describes the driver's CUDA compatibility, not an installed CUDA Toolkit. A separate toolkit is needed for compiling CUDA code, not normally for running PyTorch's prebuilt CUDA packages. Let the web UI install its compatible PyTorch dependencies rather than mixing in packages from a separate [PyTorch environment](pytorch.md).

My original `nvidia-smi` output was:

``` txt
+-----------------------------------------------------------------------------+
| NVIDIA-SMI 515.76.02    Driver Version: 517.48       CUDA Version: 11.7     |
|-------------------------------+----------------------+----------------------+
| GPU  Name        Persistence-M| Bus-Id        Disp.A | Volatile Uncorr. ECC |
| Fan  Temp  Perf  Pwr:Usage/Cap|         Memory-Usage | GPU-Util  Compute M. |
|                               |                      |               MIG M. |
|===============================+======================+======================|
|   0  NVIDIA GeForce ...  On   | 00000000:01:00.0  On |                  N/A |
| N/A   69C    P0    52W /  N/A |   3741MiB /  4096MiB |     97%      Default |
|                               |                      |                  N/A |
+-------------------------------+----------------------+----------------------+

+-----------------------------------------------------------------------------+
| Processes:                                                                  |
|  GPU   GI   CI        PID   Type   Process name                  GPU Memory |
|        ID   ID                                                   Usage      |
|=============================================================================|
|  No running processes found                                                 |
+-----------------------------------------------------------------------------+
```

This was my output from the broad search `ldconfig -p | grep cuda`. `libicudata` belongs to ICU and is not an NVIDIA CUDA library:

``` txt
libicudata.so.70 (libc6,x86-64) => /lib/x86_64-linux-gnu/libicudata.so.70
libcuda.so.1 (libc6,x86-64) => /usr/lib/wsl/lib/libcuda.so.1
```

## Install Stable Diffusion web UI

The following commands are for **Ubuntu 22.04 in WSL 2**, not Windows PowerShell. This project has its own Python requirements; the upstream launcher is tested with Python 3.10.6, so do not assume the newest Python release will work.

Install the Linux dependencies and clone a local copy of the launcher:

```bash
set -e
sudo apt update
sudo apt install wget git python3.10 python3.10-venv libgl1 libglib2.0-0
cd "$HOME"
git clone https://github.com/AUTOMATIC1111/stable-diffusion-webui.git
cd stable-diffusion-webui
export python_cmd="python3.10"
```

Place a compatible checkpoint in `$HOME/stable-diffusion-webui/models/Stable-diffusion`. Prefer a trusted `.safetensors` download and check its license and access requirements. The [original SD 1.4 checkpoint](https://huggingface.co/CompVis/stable-diffusion-v-1-4-original/resolve/main/sd-v1-4.ckpt) and its [model card](https://huggingface.co/CompVis/stable-diffusion-v-1-4-original) are historical references, not a requirement to use that model. A quoted path beginning with `"~/"` does not expand to your home directory; use `$HOME` instead.

Review the cloned scripts, then start from the project directory as a normal user:

```bash
cd "$HOME/stable-diffusion-webui"
export python_cmd="python3.10"
bash webui.sh
```

Only if the CUDA driver library cannot be found despite working GPU access, try this in the same WSL terminal before starting the launcher:

```bash
export LD_LIBRARY_PATH="/usr/lib/wsl/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
```

For subsequent starts, run the same local `webui.sh`, not a freshly downloaded script through process substitution. Open the address printed by the launcher, normally [localhost port 7860](http://127.0.0.1:7860/). WSL networking settings can affect access from the Windows browser. The original GPU had 4 GiB VRAM, so model choice and memory-saving options matter.

![stable-diffusion](_stable-diffusion-interface.webp)

## Example results

![stable-diffusion](_stable-diffusion0.webp)

![stable-diffusion](_stable-diffusion1.webp)

![stable-diffusion](_stable-diffusion2.webp)

![stable-diffusion](_stable-diffusion3.webp)
