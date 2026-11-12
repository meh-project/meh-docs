# ARM64 instruction research

This is a proposal inventory, not a statement of implemented instruction or CPU
profiles. At compiler revision `9351206`, the CLI accepts `generic` and
`cortex-a76` CPU policies; the levels sketched below are research names. Consult
the [ARM64 component guide](components/stdlib/arm64/README.md) and source for
implemented encodings and validation.

Cortex A76-specific instructions to investigate:
| Instruction family | Why it could matter |
|---|---|
| **LSE atomics** (`CAS`, `SWP`, `LDADD`, etc.) | Very useful for your atomics/channels/runtime. Avoids LL/SC retry loops in many cases. |
| **CRC32** (`CRC32B/H/W/X`, `CRC32C*`) | Potentially useful for HEFS, checksums, hashes, runtime data structures, etc. |
| **NEON SIMD** | Far broader usefulness: memcpy-ish loops, byte/string scans, comparisons, some collection operations. |
| **`SDOT` / `UDOT`** | Excellent for byte/int8 dot products; niche for normal language-generated code, potentially useful for graphics/image/ML-ish workloads. |
| **FP16/vector FP** | Useful if Meh eventually exposes `float16` or vector numerics; otherwise low priority. |
| **`LDAPR`** | Potentially useful for acquire semantics, but I would not prioritize it over LSE. |
| **AES/SHA crypto instructions** | Useful mainly in stdlib/runtime crypto rather than general codegen. |

Potential ARM64 levels:
arm64-generic
    conservative baseline

arm64-v8.2
    Cortex-A76-safe general target
    LSE
    FP/NEON
    CRC/crypto where enabled

arm64-pi5
    Cortex-A76 scheduling/tuning
    SDOT/UDOT
    known cache/core characteristics


For Apple Silicon, these are available on M1 and later:
| Feature | Meh use |
|---|---|
| **LSE** | channels, atomics, refcounts, runtime synchronization |
| **CRC32** | checksums/hashing helpers |
| **NEON** | memcpy/zeroing, byte scans, collection/string operations |
| **SDOT/UDOT** | later SIMD/image/audio/numeric work |
| **FP16/FML** | only if Meh grows half/vector numerics |
| **AES/SHA** | stdlib crypto rather than ordinary codegen |

The poterntial target "apple-m1-baseline" has:
    NEON
    FP
    FP16
    LSE
    CRC32
    RDM
    RCpc
    DotProd
    AES
    SHA2
    SHA3

Apple recommend querying features with sysctl.
x18 is always reserved on AS.
