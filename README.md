# SPC700 challenge environment

A public toolchain for independent SPC700 programming. The [behavioral specification and restrictions](SPEC.md) are public. Read them and start experimenting; no signup or email request is required. The [challenge page](https://biohack.net/snes/spc700-boot-hypothesis/) explains the purpose and provides optional contact for questions, progress and submissions.

The blank assembly workspace is in `work/`; you can use it or bring your own setup.

The image provides WLA-DX's SPC700 and 65816 assemblers, its linker, MAME and its disassembler, Python, Make and a shell. The prebuilt image adds no original or replacement IPL ROM, boot-loader source, disassembly or comparison results. The smoke test assembles inert data; it is not a boot loader or a protocol-conformance test. The specification is available in this source repository and on the challenge page, rather than bundled into the v0.1.0 image.

## Prebuilt container: Linux x86_64

Download `spc700-challenge-env-0.1.0-linux-amd64.tar.gz` and `SHA256SUMS` from the [v0.1.0 release](https://github.com/wbniv/spc700-challenge-env/releases/tag/v0.1.0). Verify with `sha256sum --check SHA256SUMS`, then load with `docker load --input spc700-challenge-env-0.1.0-linux-amd64.tar.gz`.

Run `docker run --rm --network none spc700-challenge-env:0.1.0 spc700-env-check` to check the tools.

After downloading or checking out this source repository, enter its `work/` directory and open a shell with `docker run --rm -it --network none --user "$(id -u):$(id -g)" --env HOME=/tmp --mount "type=bind,src=$PWD,dst=/work" spc700-challenge-env:0.1.0`. Files in that directory persist on your host; other container changes are discarded. Mount only your working directory. On rootless Docker, omit `--user`: container root already maps to your unprivileged host account, while supplying the host UID may make the mount unwritable. Docker Desktop users can also omit `--user` if their host requires it.

Inside that shell, run `make` to assemble `ipl.s` into `build/ipl.bin`. The starter deliberately halts: replace that placeholder with your own code. A successful build checks the 64-byte image size; it does not mean the upload protocol is implemented. Read [SPEC.md](SPEC.md) on the host or the public challenge page for the behavior to implement.

## Build from source

Check out this repository and run `docker build --tag spc700-challenge-env:0.1.0 .`. Internet access is needed during the first build, not when using the built environment.

The public Debian 13 base is digest-pinned. WLA-DX v10.6 is pinned to `89a90a56be5c2b8cf19a9afa3e1b32384ddb1a97`. Debian package repositories can change, so the recipe does not promise bit-reproducible images. The prebuilt archive is Linux amd64; other architectures can build natively where the packages are available, but are not validated for this release.

## Independence and provenance

For an independent implementation, use the public behavioral specification and CPU/assembler documentation rather than existing IPL code or disassemblies. Keep brief notes on sources and tools. Some reference sites mix CPU documentation with existing boot implementations. Prior exposure does not stop you exploring or helping with tests; mention it when sharing work.

This environment provides tools, not a guarantee of clean-room eligibility or a statement about the full contents of third-party software. Keep your own implementation and provenance record in your workspace; the public specification lists the protocol cases to check. The public image does not include an automated protocol-conformance suite; its smoke test only checks the tools.

## Licenses

The Dockerfile and helper use MIT (LICENSE). Installed tools retain their upstream licenses and notices under `/usr/share/doc/`. WLA-DX's license is retained at `/usr/share/doc/wla-dx/LICENSE`. No manuals, commercial cartridges, music or ROM archives are added by this project.

The frozen v0.1.0 image’s final smoke-test line still mentions a requested packet. That wording is obsolete: the requirements are now public here. The image itself remains a generic toolchain.
