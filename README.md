# NVIDIA ROP Check

Query the real ROP (Raster Operations Pipeline) unit count on NVIDIA GPUs under Linux, via direct ioctl calls to the NVIDIA kernel module.

**Supports:** RTX 20/30/40/50 series (Blackwell and earlier architectures)

> This tool uses the same ioctl interface as [LACT](https://github.com/ilya-zlobintsev/LACT) (Linux GPU monitoring tool), first discovered in the NVIDIA open-source kernel module sources (`ctrl2080gr.h`).

## Background

`nvidia-smi` does **not** report ROP counts. NVML's `nvmlDeviceGetNumGpuRops()` was historically unavailable on Linux. This tool bypasses that by calling the same internal driver interface that GPU-Z uses on Windows.

**Important:** Some RTX 5090 and RTX 5080 cards shipped with fewer ROPs than spec — this tool can detect that.

## Build

```bash
gcc -o ropnvml ropnvml.c
```

Requires: a C compiler (`gcc` or `clang`) and the NVIDIA proprietary driver.

## Run

```bash
sudo ./ropnvml
```

Requires root privileges to access `/dev/nvidiactl`.

## Output

```
ROP unit count: 22
ROP operations factor: 8
ROP operations count: 176
```

## Expected ROP Values (by GPU model)

*Hinweis: Die folgenden Werte geben die tatsächlich im Endprodukt aktiven ROPs wieder. Das volle GA102‑Die (maximale Konfiguration) bietet zwar 112 ROPs, jedoch deaktivieren beschnittene Varianten wie die RTX 3090 (GA102‑300) bestimmte Einheiten – daher liegt der produktreale Wert unterhalb des theoretischen Maximums.*

| GPU | Expected ROPs |
|-----|---------------|
| RTX 5090 | 176 |
| RTX 4090 | 176 |
| RTX 4080 Super | 112 |
| RTX 4080 | 112 |
| RTX 4070 Ti Super | 80 |
| RTX 4070 Ti | 80 |
| RTX 3090 | 82 |
| RTX 3080 Ti | 112 |
| RTX 3080 | 96 |

If your card reports fewer ROPs than expected, contact NVIDIA for a replacement.

## Credits

- **Miro256** — Original discovery and implementation, posted in the [NVIDIA Developer Forums](https://forums.developer.nvidia.com/t/check-the-rop-unit-count-under-linux-affects-all-rtx-50xx-cards/324769)
- **LACT project** — Uses the same ioctl interface for ROP reporting on NVIDIA GPUs
- NVIDIA open-source kernel modules (`ctrl2080gr.h`) for publishing the interface header

## License

MIT — see LICENSE file.
