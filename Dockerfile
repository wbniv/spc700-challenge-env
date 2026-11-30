# Toolchain only. The challenge packet is supplied separately.
FROM debian:13-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0 AS assembler
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates cmake gcc git libc6-dev make && rm -rf /var/lib/apt/lists/*
ARG WLA_DX_COMMIT=89a90a56be5c2b8cf19a9afa3e1b32384ddb1a97
RUN git init /src/wla-dx && cd /src/wla-dx \
    && git remote add origin https://github.com/vhelin/wla-dx.git \
    && git fetch --depth=1 origin "${WLA_DX_COMMIT}" && git checkout --detach FETCH_HEAD \
    && cmake -S . -B /build -DCMAKE_BUILD_TYPE=Release \
    && cmake --build /build --parallel 2 --target wla-spc700 wla-65816 wlalink
FROM debian:13-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
LABEL org.opencontainers.image.title="SPC700 challenge toolchain" \
      org.opencontainers.image.description="Assembler and emulator tools; challenge packet supplied separately" \
      org.opencontainers.image.source="https://github.com/wbniv/spc700-challenge-env" \
      org.opencontainers.image.version="0.1.0"
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates less make mame mame-tools python3 \
    && rm -rf /var/lib/apt/lists/* && mkdir -p /usr/share/doc/wla-dx /work
COPY --from=assembler /build/binaries/wla-spc700 /build/binaries/wla-65816 /build/binaries/wlalink /usr/local/bin/
COPY --from=assembler /src/wla-dx/LICENSE /usr/share/doc/wla-dx/LICENSE
COPY bin/spc700-env-check /usr/local/bin/spc700-env-check
ENV PATH="/usr/games:${PATH}"
WORKDIR /work
CMD ["bash"]
