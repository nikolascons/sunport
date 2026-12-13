# Contributing to sunport

Thank you for helping improve `sunport`! Because this project moves fast across Windows NVIDIA, Windows AMD, and Linux/Proton, please follow these guidelines so maintainers can review and merge your work quickly and safely.

## Pull Request Rules
1. **Keep PRs small and focused.** One PR = one bug fix, optimization, or feature. Large multi-feature PRs are hard to bisect and will be asked to split.
2. **Never break Windows NVIDIA Stable (`main`).** A change that is correct and no slower everywhere ships everywhere. A workaround is gated on the property that causes the problem (a driver behaviour, a device feature or limit, a vkd3d-proton behaviour); `on_wine()` / `is_amd()` only when Wine or the vendor itself is the cause. AMD-only work may also target `amd-test`; Linux work targets `main`.
3. **State cache impact honestly.** Any change to `crates/sunport-shader/` or `shaders/` invalidates users' compiled shader/pipeline caches — note `NONE`, `PARTIAL`, or `FULL` in the PR template.
4. **Add tests and report real hardware honestly.** Always run:
   ```pwsh
   cargo test --workspace
   cargo check --workspace --features diagnostics
   cargo build --release -p sunport
   ```
   Clearly state whether a change was tested in-game (and on which GPU/driver/OS) or unit-tested only.
5. **Respect `blobs.rs` scoping (PR #376).** Native Windows PSO blobs must stay scoped by adapter, driver version, and PIX mode (`legacy_windows_blobs_are_ignored_and_incomplete_identity_reuses_only_memory` must pass).
6. **Pure LF on Linux scripts.** All files under `linux/` must use LF line endings and pass `bash -n`.
7. **Zero copyrighted or binary files.** Never commit `.exe`, `.dll`, `.pdb`, game files, dumps, keys, or piracy/repack links. All contributions are licensed under **GPL-3.0-or-later**.

## Windows Toolchain Checks

For faster iteration on a code change, first run its focused test and the touched crate's library tests, for example `cargo test -p sunport-hle --lib <test-filter>` and `cargo test -p sunport-hle --lib`. Run the workspace checks in Rule 4 before opening the PR.

On Windows, verify with both the GNU and MSVC 1.100 toolchains. Run MSVC tests from a Visual Studio developer environment with `rustup run 1.100.0-x86_64-pc-windows-msvc cargo test -p <crate> --lib`. For GNU commands, put the matching MinGW runtime DLL directory before other MinGW directories on `PATH`; in PowerShell, set `$env:RUSTFLAGS = '-C link-arg=-luuid'` when testing `sunport-gpu`. For GNU clippy, use a separate target directory such as `$env:CARGO_TARGET_DIR = 'target\gnu-lint'`.

If a change touches GPU cache paths, also run `cargo test -p sunport-gpu legacy_windows_blobs_are_ignored_and_incomplete_identity_reuses_only_memory` to preserve the adapter, driver, and PIX scoping required by PR #376.

## Maintainers
Sunport is maintained by its owner (see `.github/CODEOWNERS`). Every merge to `main` needs green CI and the owner's review; release tags (`v*`) are made by the owner only. Contributors with a record of clean, well-tested PRs or accurate log triage may be invited to help review.
