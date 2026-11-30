# Release validation — 0.1.0

Validated 2026-11-30 on Linux amd64 with rootless Docker.

- [x] Build completed from the public digest-pinned Debian base and pinned WLA-DX source.
- [x] Smoke test passed with networking disabled under container UID/GID 1000:1000.
- [x] SPC700 assembler and linker produced the expected inert data image.
- [x] WLA-DX 65816 assembler and linker built a test cartridge that does not drive the upload protocol.
- [x] MAME 0.276 started the SNES headlessly with synthetic input, without the original IPL ROM.
- [x] With rootless Docker's default mapped user, a mounted workspace retained the expected host-owned file after exit.
- [x] The published source build context adds only the generic tools and the inert-data smoke helper. No challenge contract, candidate loader, research record, ROM archive or participant source is copied into the image.

The environment check is not a protocol-conformance test or a clean-room certification. Other platforms and rootful Docker were not tested for this release. Installed Debian packages retain their own licenses and may change in future source builds.
