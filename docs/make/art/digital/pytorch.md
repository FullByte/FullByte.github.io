---
date: 2023-12-22
modified: 2024-04-30
description: PyTorch CUDA checks and historical deep-daze and Big Sleep image-generation experiments.
tags:
- Making
- Art
---

# PyTorch

## Installation

Use a separate Python environment for these experiments. For a current installation, choose the operating system, package manager and supported compute platform in the [official PyTorch selector](https://pytorch.org/get-started/locally/). Use the command it provides for that environment.

Prebuilt CUDA-enabled PyTorch packages include their CUDA runtime dependencies. They require a compatible NVIDIA GPU and driver, but **do not normally require a locally installed CUDA Toolkit**. A toolkit is needed when building PyTorch or CUDA extensions from source; see the [source-build requirements](https://github.com/pytorch/pytorch#from-source).

`nvidia-smi` shows driver information; its CUDA version is the driver's compatibility level. `nvcc -V` reports a locally installed toolkit, if any, and is not the version you must blindly match when choosing a PyTorch wheel.

```sh
nvidia-smi
```

Optional tools:

- [CUDA Toolkit](https://developer.nvidia.com/cuda-downloads), for source builds or CUDA development.
- [Miniconda](https://www.anaconda.com/docs/getting-started/miniconda/main), for managing environments.

The previous source-build dependency list, including `dataclasses` and a pinned `libuv`, is not a prerequisite for installing prebuilt PyTorch. Follow the requirements for the selected release instead.

### Historical CUDA 11.1 Example

These PyTorch 1.8.1-era commands are historical Windows examples, not recommendations for a current Python environment. Check the [previous-version guide](https://pytorch.org/get-started/previous-versions/) for supported Python versions and matching packages. Choose one installation method, not both.

```sh
conda install pytorch==1.8.1 torchvision==0.9.1 torchaudio==0.8.1 cudatoolkit=11.1 -c pytorch -c conda-forge
```

```sh
python -m pip install torch==1.8.1+cu111 torchvision==0.9.1+cu111 torchaudio==0.8.1 -f https://download.pytorch.org/whl/torch_stable.html
```

## Check CUDA

``` python
import torch

print("PyTorch:", torch.__version__)
print("Build CUDA:", torch.version.cuda)
if not torch.cuda.is_available():
    raise RuntimeError("CUDA is unavailable; check the PyTorch build, GPU and driver.")
print("GPU:", torch.cuda.get_device_name(0))
print(torch.rand(5, 3, device="cuda"))
```

This checks a real GPU allocation, not just CPU tensor creation. Tensor values vary. The screenshot below is the original, simpler test on Python 3.9.1:

![test pytorch](_pytorch-test.webp)

## deep-daze

|What|Where|
|-|-|
|Source|<https://github.com/lucidrains/deep-daze>|
|Install|`python -m pip install deep-daze`|

deep-daze is an older CLIP/SIREN experiment. Its GPU and dependency requirements differ from a current PyTorch installation; use an isolated, compatible environment rather than assuming the latest packages work unchanged.

### deep-daze examples

- Create Image: ```imagine "a house in the forest"```
- Try a deeper network: ```imagine "shattered plates on the ground" --deeper```
- Try more layers: ```imagine "stranger in strange lands" --num-layers 32```

More layers require additional resources and do not guarantee better results for every prompt.

I created a video from all 34 pictures generated while running `imagine "a house in the forest"`. That animation is not embedded here; the earlier screenshot shows the PyTorch test, not generated artwork.

This **PowerShell 7** example runs deep-daze for **up to 60 minutes**, then converts saved progress frames to MP4 and animated WebP. It requires `imagine` and FFmpeg in the active environment. PowerShell 7 is required for terminating the generator's process tree, including launcher subprocesses. Use a short, filename-safe prompt; the example uses the upstream six-digit frame names with timestamps disabled.

``` ps1
if ($PSVersionTable.PSVersion.Major -lt 7) { throw "Use PowerShell 7 for this example." }
$text = "Correct Horse Battery Staple"
$imaginePath = (Get-Command imagine -CommandType Application -ErrorAction Stop).Source
$ffmpegPath = (Get-Command ffmpeg -CommandType Application -ErrorAction Stop).Source
$DesktopPath = [System.Environment]::GetFolderPath([System.Environment+SpecialFolder]::Desktop)
$folder = $text -replace " ", "_"
$fullpath = Join-Path $DesktopPath $folder
New-Item -Path $fullpath -ItemType Directory -ErrorAction Stop | Out-Null

$arguments = @("`"$text`"", "--save-progress", "--save-every", "10", "--save-date-time=False", "--open-folder=False")
$generator = Start-Process -FilePath $imaginePath -ArgumentList $arguments -WorkingDirectory $fullpath -NoNewWindow -PassThru
try {
    if (-not $generator.WaitForExit(3600000)) {
        $generator.Kill($true)
        $generator.WaitForExit()
        Write-Warning "60-minute limit reached; converting the frames already saved."
    } elseif ($generator.ExitCode -ne 0) {
        throw "imagine failed with exit code $($generator.ExitCode)"
    }
} finally {
    if (-not $generator.HasExited) {
        $generator.Kill($true)
        $generator.WaitForExit()
    }
    $generator.Dispose()
}

$firstFrame = Join-Path $fullpath "$folder.000001.jpg"
if (-not (Test-Path -LiteralPath $firstFrame)) {
    throw "No numbered progress frames found; check the output or run for longer."
}
$pattern = Join-Path $fullpath "$folder.%06d.jpg"
$mp4 = Join-Path $fullpath "$folder.mp4"
$webp = Join-Path $fullpath "$folder.webp"
& $ffmpegPath -framerate 5 -start_number 1 -i $pattern -c:v libx264 -pix_fmt yuv420p $mp4
if ($LASTEXITCODE -ne 0) { throw "MP4 conversion failed with exit code $LASTEXITCODE" }
& $ffmpegPath -i $mp4 -vf "fps=10,scale=512:-1:flags=lanczos" -vcodec libwebp -lossless 0 -compression_level 6 -q:v 50 -loop 0 -preset picture -an $webp
if ($LASTEXITCODE -ne 0) { throw "WebP conversion failed with exit code $LASTEXITCODE" }
```

The script refuses to reuse an existing output directory, preventing old and new frames from being mixed. Upstream numbering starts at `000001`; the unnumbered JPEG is repeatedly overwritten. A timed-out run is deliberately stopped, while an early generation failure or a failed conversion is reported.

### deep-daze script

``` python
from deep_daze import Imagine

imagine = Imagine(
    text = 'cosmic love and attention',
    num_layers = 24,
    save_every=4,
    save_progress=True,
    save_date_time=True,
)
imagine()
```

## Big Sleep

|What|Where|
|-|-|
|Source|<https://github.com/lucidrains/big-sleep>|
|Install|`python -m pip install big-sleep`|

Big Sleep is an older CLIP/BigGAN experiment, not Stable Diffusion. As with deep-daze, check its upstream requirements in a separate environment.

### Big Sleep example

- Create Image```dream "a pyramid made of ice"```

### Big Sleep script

``` python
from big_sleep import Imagine

dream = Imagine(
    text = "fire in the sky",
    lr = 5e-2,
    save_every = 25,
    save_progress = True
)

dream()
```
