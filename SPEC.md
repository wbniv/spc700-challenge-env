# SPC700 protocol-conformance challenge
Version 1.0 · 2026-12-01

Implement the externally visible upload interface in a 64-byte image. This first track checks the protocol; it is not a claim of complete boot-ROM compatibility.

## Challenge restrictions

1. Supply an exactly 64-byte image for the IPL region, 0xFFC0–0xFFFF. All code, constants and reset-vector bytes required by the candidate must fit in that image.
2. Use native SPC700 execution and the normal hardware interface. RAM may hold scratch data, but the loader must not require preloaded helper code, emulator shortcuts, a modified host uploader or specially chosen payload bytes.
3. For this track, upload destinations and execution targets are ordinary RAM in 0x0200–0xFFBF. Test blocks stay within this range. Direct writes to memory-mapped device registers and transfers over the end of the address space are outside this version.
4. Handle different valid addresses, payload contents, nonzero command flags and host delays. The host waits for acknowledgements; no cycle-exact match to an existing implementation is required.
5. Instruction selection, register use, scratch locations and internal control flow are your choices. There is no required byte difference or similarity score.

## Ports

| Port | Host | SPC700 | Purpose |
|---|---|---|---|
| Port 0 | 0x2140 | 0xF4 | Handshake token / byte index |
| Port 1 | 0x2141 | 0xF5 | Command flag / data byte |
| Port 2 | 0x2142 | 0xF6 | Destination or entry address, low byte |
| Port 3 | 0x2143 | 0xF7 | Destination or entry address, high byte |

A write by one processor is read through the corresponding port by the other. Each direction has its own latch; a processor does not simply read back its own write.

## Observable behavior

1. **Ready.** After reset, announce 0xAA on port 0 and 0xBB on port 1. The host waits for both.
2. **Initial command.** The host places an address on ports 2–3 and writes 0xCC to port 0 after setting port 1. A nonzero port 1 requests a data block; zero requests execution at that address. Acknowledge by echoing the command token on port 0.
3. **Data.** For a data block, the host supplies a byte on port 1 and an index on port 0, starting at zero. Accept it at the destination and echo its index. Subsequent bytes use successive indices modulo 256 and consecutive destination addresses. An index wrap does not restart the destination address.
4. **Next command.** After the final byte is acknowledged, the host supplies a new address and command flag, then advances the last byte token by two modulo 256, advancing once more if that would produce zero. Echo the new command token. A nonzero flag starts another block with index zero; zero transfers execution to the supplied entry address.

## Conformance cases

- A single block: every byte reaches the requested address, then execution reaches the requested entry.
- Several blocks at different addresses: all bytes land correctly, with an index restart for each block.
- A block longer than 256 bytes and a destination near a page boundary: index wrap and address-page carry are handled independently.
- No-payload execution: the initial 0xCC command has a zero flag and starts code already present at the requested RAM address. No transfer block is opened.
- Vary payload values, addresses, nonzero flags and permitted host delays; the result must not rely on a single example uploader.

## Scope

No-payload execution here means an initial execute command, not cancellation of a data block already waiting for its first byte. Startup RAM clearing, register values handed to the program, undocumented entry points and full software or hardware compatibility are outside this first track. A protocol result does not settle those questions.

## Independent work

For an independent implementation, work from this behavior description and CPU/assembler documentation rather than existing IPL code or disassemblies. Keep brief notes on the sources and tools you use. Prior exposure does not stop you exploring or helping with tests; mention it if you share work.

Questions, unfinished experiments and completed implementations are welcome: will@biohack.net. No contact is required to start.
