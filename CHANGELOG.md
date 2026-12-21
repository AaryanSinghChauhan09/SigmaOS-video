# Changelog

## Unreleased

### Added

- Add CONTRIBUTING.md (2026-12-02, `774f674`)
- Add SECURITY.md (2026-12-02, `7687a7d`)
- Add docs directory (2026-12-02, `1dbbc0e`)
- Add CHANGELOG.md (2026-12-02, `a968028`)
- Add Wiki documentation link to README (2026-11-24, `8d5c88b`)
- Add AGENTS.md and COMPONENT.tomL (2026-11-23, `ead1d14`)

### Fixed

- cxxqt method name is refreshSigmaosTheme; tolerate unreachable SigmaOS mirror on aarch64 (2026-12-07, `4241c2b`)

### Changed

- Normalize license to GPL-3.0-or-later (2026-12-02, `3933c49`)
- tools-sigmaos v2.1: dual manifest dep parsing + check command (2026-11-24, `7d2cdad`)
- Upgrade tools-sigmaos.sh to v2 with interconnect commands (2026-11-24, `f585d48`)
- Update component ID: omareel → sigmaos-video (2026-11-24, `e22d13f`)
- SigmaOS fork branding (2026-11-23, `d20ddf0`)
- frame times cut short by the deadline fail instead of passing as complete (2026-11-09, `8c829e7`)
- time limits on in-process FFmpeg, rotated thumbnails to ffmpeg, keep the export's prepared decoder (2026-11-09, `b3f0d8a`)
- Capture-exclusion plugin for Hyprland 0.56 and 0.57 in one package (2026-11-09, `0832bf5`)
- Editor preview: the camera bubble eases a shape, size or position edit (2026-11-09, `0f0a6a3`)
- Recording bar: exit cleanly, and keep the self-view host out of the terminal (2026-11-09, `4fea970`)
- Measure the third round of startup work on n1x (2026-11-09, `dac1569`)
- Export faster: YUV frames on the GPU, direct pipes, decoders started ahead (2026-11-09, `e118ea0`)
- take the plugin check from a thread main starts (2026-11-09, `53b7ae1`)
- the filmstrip waits for the video's first frame (2026-11-09, `817abd0`)
- Open FFmpeg's libraries when needed instead of linking them (2026-11-09, `ceb6fb9`)
