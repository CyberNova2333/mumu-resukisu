<h1 align="center">MuMu ReSukiSU</h1>

<p align="center">
  <strong>English</strong> | <a href="README.md">简体中文</a>
</p>

<p align="center">
  <strong>Root adaptation, offline build, and rollback-capable installer for a fixed MuMu engine</strong>
</p>

<p align="center">
  <a href="pyproject.toml"><img src="https://img.shields.io/badge/Python-3.11%2B-blue.svg" alt="Python 3.11+" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPLv2--only-blue.svg" alt="License: GPL-2.0-only" /></a>
</p>

<p align="center">
  <a href="https://mumu-resukisu.cbnv.me/docs/">Online docs</a> · <a href="docs-site/api-reference/index.md">API &amp; CLI reference</a> · <a href="docs-site/en/index.md">English Docs</a> · <a href="repo-docs/README.md">Engineering guide</a> · <a href="docs-site/docs/index.md">Build &amp; operations</a> · <a href="docs-site/docs/validation.md">Stage validation</a> · <a href="https://docs.cbnv.me/mumu-resukisu/">Central docs site</a>
</p>

For the fingerprint-matched **MuMu Android 15 `x86_64`** emulator engine, this project provides offline ReSukiSU kernel module and user-space tool builds, whole-disk VDI COW byte auditing, and a single-instance Windows exclusive-handle installation flow with rollback.

## Scope and Explicit Non-goals

- **Supported**: Linux/WSL builds of `kernelsu.ko` (`vermagic=6.1.90-perf+`, 235 external symbols verified), `driver-init`, `resukisu-migrate-prestage`, and `boot`/`system`/`vendor` partition preparation with ASAN/UBSAN and 32-bit host model tests; cross-platform VDI 1 MiB COW semantics re-reading all 2,465,270,784 virtual bytes to prove no out-of-bounds writes; Windows triple-shutdown and exclusive `CreateFileW(share=0)` write with `rollback.vdi` restoration.
- **Not supported**: other Android versions or unknown MuMu fingerprints; modifying digests to bypass checks or unknown/32-bit daemons; shipping images, kernels, or APKs; automatic target upgrades.

## Core Capabilities

- **Fixed fingerprint gate**: `extract` and `assemble` verify the base disk SHA-256, 2,465,270,784-byte capacity, partition digests, and the 235-symbol kernel set.
- **Cross-platform offline partition build**: exports and compiles `kernelsu.ko`, `driver-init`, and `resukisu-migrate-prestage` from a pinned upstream commit, restricting partition edits to allowed slots and nodes.
- **Whole-disk VDI COW audit**: re-reads every virtual byte using 1 MiB parent/delta/zero/unallocated semantics and ensures zero out-of-bounds changes.
- **Single-instance write and rollback**: acquires an exclusive `CreateFileW` handle, persists a `rollback.vdi` backup, and restores private system disks by transaction ID without touching `/data`.
- **Stock migration and release isolation**: migrates only the exact 3,753,880-byte stock `/system/xbin/dusk` with a persistent `/data` backup; `fetch-release` and `register-release.py` never change the fixed build target automatically.

## Quick Start

See [English Docs](docs-site/en/index.md), [Build &amp; operations](docs-site/docs/index.md), and [API &amp; CLI reference](docs-site/api-reference/index.md) for the complete workflow and commands.

## FAQ

See the Chinese README and [English Docs](docs-site/en/index.md) for detailed boundaries, validation stages, and troubleshooting.

## Reading Paths

- [Engineering guide](repo-docs/README.md)
- [English Docs](docs-site/en/index.md)
- [Stage validation](docs-site/docs/validation.md)
- [API &amp; CLI reference](docs-site/api-reference/index.md)

## License and Acknowledgements

- Software code is licensed under **GPL-2.0-only**; see [LICENSE](LICENSE).
- Documentation in `docs-site/` and `repo-docs/` is additionally offered under CC BY-SA 4.0 for the central docs site at <https://docs.cbnv.me/mumu-resukisu/>; see [ASSETS_LICENSES.md](ASSETS_LICENSES.md) and [CONTRIBUTING.md](CONTRIBUTING.md).
