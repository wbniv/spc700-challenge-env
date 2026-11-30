# SPC700 challenge environment

A public toolchain for independent SPC700 programming. The specification, starter workspace, behavioral tests and submission instructions are supplied separately: [request the packet](https://biohack.net/snes/spc700-boot-hypothesis/).

The image provides WLA-DX's SPC700 and 65816 assemblers, its linker, MAME and its disassembler, Python, Make and a shell. This project adds no original or replacement IPL ROM, boot-loader source, disassembly, comparison results or challenge packet. The smoke test assembles inert data; it is not a boot loader or a protocol-conformance test.

## Prebuilt container: Linux x86_64

Download `spc700-challenge-env-0.1.0-linux-amd64.tar.gz` and `SHA256SUMS` from the [v0.1.0 release](https://github.com/wbniv/spc700-challenge-env/releases/tag/v0.1.0). Verify with `sha256sum --check SHA256SUMS`, then load with `docker load --input spc700-challenge-env-0.1.0-linux-amd64.tar.gz`.

Run `docker run --rm --network none spc700-challenge-env:0.1.0 spc700-env-check` to check the tools.

From your packet's workspace, open a shell with `docker run --rm -it --network none --user "$(id -u):$(id -g)" --env HOME=/tmp --mount "type=bind,src=$PWD,dst=/work" spc700-challenge-env:0.1.0`. Files in that directory persist on your host; other container changes are discarded. Mount only your working directory. On rootless Docker, omit `--user`: container root already maps to your unprivileged host account, while supplying the host UID may make the mount unwritable. Docker Desktop users can also omit `--user` if their host requires it.

## Build from source

Check out this repository and run `docker build --tag spc700-challenge-env:0.1.0 .`. Internet access is needed during the first build, not when using the built environment.

The public Debian 13 base is digest-pinned. WLA-DX v10.6 is pinned to `89a90a56be5c2b8cf19a9afa3e1b32384ddb1a97`. Debian package repositories can change, so the recipe does not promise bit-reproducible images. The prebuilt archive is Linux amd64; other architectures can build natively where the packages are available, but are not validated for this release.

## Independence and provenance

When requesting the packet, record your sources, tools and any previous exposure to IPL implementations. Public reference sites sometimes mix CPU documentation with boot-code implementations; ask for the participant references first.

This environment provides tools, not a guarantee of clean-room eligibility or a statement about the full contents of third-party software. Keep your own implementation and provenance record in your workspace; the behavioral tests come with the packet.

## Licenses

The Dockerfile and helper use MIT (LICENSE). Installed tools retain their upstream licenses and notices under `/usr/share/doc/`. WLA-DX's license is retained at `/usr/share/doc/wla-dx/LICENSE`. No manuals, commercial cartridges, music or ROM archives are added by this project.
