# Install paths (Linux aarch64)

The runtime target is **Linux aarch64 + NVIDIA GPU (Blackwell SM 12.1) + CUDA 13.0-aligned wheels**.  
Two host setups are supported:

| Path | Who it’s for |
|---|---|
| **A — Native Linux ARM64** | Ubuntu 24.04 (or similar) on the Spark / aarch64 box |
| **B — Windows ARM64 + WSL2** | Windows 11 ARM64 host with Ubuntu 24.04 in WSL2 (verified bring-up class) |

Docker (below) works on **both** once the guest can see the GPU. A bare venv build is the same on A and B; only host prerequisites differ.

Weights are **not** shipped. Download them yourself ([manifest/models.md](../manifest/models.md)).

## Shared prerequisites

- GPU: NVIDIA RTX Spark class, compute capability **12.1**, enough free VRAM to load the model at your chosen `mem-fraction-static` (demo profile assumes a large card).
- OS guest: **Ubuntu 24.04 aarch64** recommended (`python3.12`, `build-essential`, `git`, `curl`).
- Network for first build: GitHub + PyPI (or a wheel mirror).
- Disk: tens of GiB for the venv/wheelhouse **plus** ~45 GiB+ for target model and ~1 GiB for the DFlash2 draft.
- RAM / virtual memory: loading the large NVFP4 / MTP-PLE shard via `mmap` needs a high commit limit (on the order of **≳ 55 GiB** combined RAM+swap). Undersized swap is a common first-boot failure.
- In-venv CUDA **13.0** toolchain alignment with `torch 2.14.1+cu130` — do not mix 13.5 compiler headers into that venv.

## Path A — Native Linux ARM64

1. Install NVIDIA driver + CUDA userspace appropriate for the Spark; confirm `nvidia-smi` and that `torch` will see `cuda` `12.1` / device.
2. Install Docker Engine + [NVIDIA Container Toolkit](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/install-guide.html) **or** use the bare venv flow in [README](../README.md).
3. Confirm the driver libraries are on the normal Linux paths (no WSL `cuda-link` indirection required for Docker).
4. Ensure swap/RAM meets the mmap guidance above (`free -h`, `swapon --show`).
5. Continue with **Build & run** below.

## Path B — Windows ARM64 + WSL2

1. Windows 11 ARM64 with an NVIDIA driver that supports the Spark in WSL.
2. WSL2 + Ubuntu 24.04 (`wsl -l -v` should show version **2**).
3. Configure `.wslconfig` so the distro has enough memory **and swap**. The large safetensors `mmap` needs a high **CommitLimit**; a common working class is on the order of `memory=16GB` and `swap=48GB` (adjust to your host). Apply with `wsl --shutdown`, then reopen Ubuntu.
4. Inside Ubuntu: `nvidia-smi` must work. For bare-metal-in-WSL venvs, `libcuda` often lives under `/usr/lib/wsl/lib` — Docker + NVIDIA Container Toolkit is the smoother path for newcomers.
5. Install Docker **inside WSL** (or use a documented WSL2 GPU + Docker setup you already trust) and the NVIDIA Container Toolkit.
6. Continue with **Build & run** below.

### WSL-only gotchas

- Default WSL swap is often too small → OOM while mapping the big shard.
- Building or JITing with too many parallel jobs can wedge WSL swap; if compiles die, lower parallelism (e.g. `MAX_JOBS=2`).
- Do not point the demo at a private research host port; compose defaults to `127.0.0.1:30000`.

## Build & run (both paths)

### Option 1 — Docker (recommended first bring-up)

```bash
# from this repository root
export MODEL_HOST_DIR=/absolute/path/to/models   # contains target + draft dirs
cp profiles/spark-qwen4.env.example .env         # edit paths if needed
docker compose build                             # no weight download
docker compose up
```

See [Dockerfile](../Dockerfile) / [docker-compose.yml](../docker-compose.yml). Image build does **not** pull models.

### Option 2 — Bare venv (advanced)

1. Clone `sgl-project/sglang` at the commit in [manifest/BASE.md](../manifest/BASE.md).
2. Create a Python 3.12 venv; `pip install -r manifest/sglang-env.lock.txt` (skip the lock’s editable `sglang` VCS line if you install from the local clone).
3. `pip install -e <sglang>/python` from the **clean** base, then `bash scripts/apply-patches.sh <sglang>`.
4. Serve with flags from [profiles/spark-qwen4.env.example](../profiles/spark-qwen4.env.example).

Exact private-host promote/rollback tooling is intentionally **not** in this public tree.

## Verify you’re on the right architecture

```bash
uname -m          # expect aarch64
nvidia-smi -L     # expect an SM 12.x device
```

x86_64 hosts are out of scope for this lock/image until someone contributes a separate verified pin set.
