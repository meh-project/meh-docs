# mas

Installed as `bin/mas` by the repository's `mehc install` and included in
compiler distribution archives and installers.

`mas` is Meh's multi-architecture assembler for `arm64` and `amd64`. It is a
CLI frontend over the standard library's native assembly and object modules
(`stdlib/nativeasm`, `stdlib/arm64`, `stdlib/amd64`, `stdlib/arm64obj`,
`stdlib/amd64obj`, and `stdlib/object/pooka`).

## Targets and object formats

Pass `-T <os>/<arch>` (or `--target`) to select the output container format
(defaults to the host platform):

- **ELF64:** `linux/arm64`, `freebsd/arm64`, `openbsd/arm64`, `netbsd/arm64`, `none/arm64`, `linux/amd64`, `freebsd/amd64`, `openbsd/amd64`, `netbsd/amd64`, `none/amd64`
- **Mach-O:** `darwin/arm64`, `darwin/amd64` (`macos` is accepted as an alias for `darwin`)
- **COFF:** `windows/amd64`
- **POOKA:** `ennui/arm64` (direct POOKA relocatable emission without an intermediate ELF step)

## CPU profiles

Pass `--cpu <profile>` to select architectural feature gates. Source `.arch`
directives are checked strictly and cannot enable extensions beyond the
selected CPU profile:

- **ARM64:**
  - `generic` — baseline ARMv8.0-A + NEON/FP
  - `apple-m1` — baseline + CRC32 + Crypto + LSE
  - `cortex-a76` — ARMv8.2-A + CRC32 + Crypto + LSE + DotProd (`sdot`/`udot`) + RCPC (`ldapr`/`ldaprb`/`ldaprh`) + FP16 (`fadd`/`fsub`/`fmul`/`fdiv` on `h` registers), plus OS/kernel system instructions (`mrs`/`msr`, `dmb`/`dsb`/`isb`, `dc`/`ic`/`tlbi`/`sys`)
- **AMD64:**
  - `generic` / `x86-64` — baseline x86-64
  - `x86-64-v2` — adds SSE4.2 (`crc32`) and `popcnt`
  - `x86-64-v3` — adds BMI (`tzcnt`, `lzcnt`) and v3 profile bits

Defaults when `--cpu` is omitted: `apple-m1` on `darwin/arm64`, `cortex-a76`
on other `arm64` targets, and `x86-64` on `amd64`.

## Usage

```sh
mas [options] <input>
```

Use `-` as `<input>` to read assembly source from standard input.

Options:
- `-T`, `--target <os>/<arch>` — target platform and object format
- `--cpu <profile>` — CPU feature profile
- `-o`, `--out <path>` — output object path (defaults to `<stem>.o`, or `out.o` for stdin)
- `-I`, `--include <dir>` — add assembly include search directory
- `-D`, `--define <NAME[=VALUE]>` — define assembly preprocessor macro
- `-g`, `--debug` — emit debug information when supported
- `-V`, `--version` — print version and exit
- `-h`, `--help` — show help

### Examples

```sh
# Assemble an ARM64 ELF object for Cortex-A76
mas -T linux/arm64 --cpu cortex-a76 -o kernel.o kernel.s

# Assemble directly into a POOKA relocatable object for Ennui
mas -T ennui/arm64 --cpu cortex-a76 -o kernel.pook kernel.s

# Assemble an AMD64 Mach-O or COFF object
mas -T darwin/amd64 --cpu x86-64-v2 -o helper.o helper.s
mas -T windows/amd64 --cpu x86-64-v3 -o helper.obj helper.s

# Closed-loop verification with mob
mob --cpu cortex-a76 --emit-asm kernel.o > roundtrip.s
mas -T linux/arm64 --cpu cortex-a76 -o kernel2.o roundtrip.s
```

## Build and verification

```sh
mehc build tools/mas -o /tmp/meh-build/mas --static-stdlib --stdlib ./stdlib
sh tests/toolchain/mas_mob_roundtrip_test.sh /tmp/meh-build/mas /tmp/meh-build/mob
```
