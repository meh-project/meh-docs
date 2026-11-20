# Ennui userspace builds

The Ennui SDK programme builder uses Meh's native ARM64 backend for
userspace programmes, including managed `fetch`. It assembles the startup
code and syscall veneers, compiles the C helpers and links them with the Meh
object into an ENCL image. Set `MEH_BACKEND=llvm` to use LLVM for Meh object
generation. Kernel, monitor and host builds select their backends separately.

For direct compiler builds, use `mehc build -T ennui/arm64 --runtime none`.
The default `--format encl3` emits chunked ENCL revision 3. Use
`--format pooka` to link with SDK startup objects and foreign code, or
`--format encl` for legacy ENCL v1/v2. The default entry is `mehfn.Entry`.
The SDK selects `mehfn.ManagedEntry` for managed programmes, which explicitly
import their runtime as programme source. Declared foreign symbols resolve
during the final link. Native builds support static data and BSS and reject
initialisation that requires a constructor array.

The compiler repository also includes an EL0 module that wraps Ennui
userspace ABI v2 object syscalls. Include it with `@inc` to use `HeapOpen`,
`HeapAlloc` and `HeapClose`, which build a bounded chunk heap from one-page
data objects. Heap headers live in EL0 memory and carry no kernel authority.
