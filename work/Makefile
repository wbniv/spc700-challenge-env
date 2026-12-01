.PHONY: all
all: build/ipl.bin

build/ipl.o: ipl.s
	mkdir -p build
	wla-spc700 -o $@ $<

build/ipl.bin: build/ipl.o ipl.link
	wlalink -r ipl.link $@
	python3 -c 'from pathlib import Path; n = Path("build/ipl.bin").stat().st_size; assert n == 64, f"Size check failed: {n} bytes"; print("64-byte image built. This size check does not check protocol behavior.")'
