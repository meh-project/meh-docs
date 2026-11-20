# Backend verification and test reuse

Use this procedure for direct ARM64 changes and as the starting checklist for an
amd64 port. The [backend reference](darwin-arm64-backend.md) describes current
behaviour. Measured samples remain under [benchmark results](../meh-bench/selfhost/results).
The test runners and their `--list` output own the current inventory, rather than
historical file/check counts in documentation.

## Choose the smallest useful test set

A new test must cover previously untested behaviour or replace weaker coverage.
Prefer parameter rows in an existing family. Batch old/new helper oracles and
boundary cases into one image per backend where flags and effective inputs match.
Label backend, policy, fixture and expected failure in diagnostics. Share setup
and compilation; retain distinct runtime rows and expected rejections.

| Change area | Existing coverage to reuse | Required distinctions |
| --- | --- | --- |
| Parsing, typing, calls and ABI | `../meh-bench/darwin-arm64/run.sh`, constructor/call/interface families | Resolution precedence, mutable descriptor freshness, argument/result order, nested calls, register/stack and indirect-result boundaries |
| Machine facts, allocation and frames | Machine-unit and allocation/frame families in the same driver | Unknown instructions, register aliases/partial writes, CFG edges, call clobbers, save/restore, stack growth and conservative fallbacks |
| Owning-local list access | Indexed-list, integer-sort and strings families | Signed/unsigned widths, bounds traps, owner replacement during index/RHS evaluation, same/overlapping lists, managed/float/borrowed/field/temporary fallbacks |
| Lifetime lowering | Operator/operand lifetime, accumulator and `tests/memory/run.sh` | Evaluation and failure order, alias escape, shadowing, manual/borrowed values, defer/destructor order, multiple/indirect results and zero leaks |
| String/search helpers | Existing strings and scanner/text-module families | Empty/default-empty, NUL/high bytes/UTF-8, longer patterns, first/late mismatch, extreme offsets, cursor/line/column preservation and script compatibility |
| Runtime lifecycle | Existing coroutine migration, cancellation, scope-owner and gzip families | Calls, recursion, stack growth, suspension, cancellation, cleanup and worker/arena settings |
| Build/cache logic | `tests/toolchain/cache_transitive_test.sh`, `darwin_arm64_runtime_cache_test.sh`, `darwin_arm64_runtime_pipeline_cache_test.sh` | Cold/hit/edit for imported Meh and external C/assembly; concurrent publication, output reuse and pipeline/policy switching |
| Cache clearing and clean | `tests/toolchain/cache_library_clear_test.sh`, `runtime_provider_clean_test.sh` | Generated library caches and records removed; installed providers, unrelated entries, user files and external symlink targets preserved |
| Documentation APIs | `tests/toolchain/docs_api_test.sh` | Native and LLVM extraction, Markdown/JSON generation, unreadable-input failure and leak checks |
| Ennui output | `tests/toolchain/arm64_native_freestanding_test.sh`, `tests/toolchain/ennui_pooka_test.sh`, `tests/pooka/run.sh` | Multi-result calls, foreign veneers, managed ownership, direct and separately linked ENCL, deterministic output and failed-link preservation |
| Installation/project layout | Existing package-layout and declarative-project families | `mld` presence/execution, compiler-directory entry, multiple targets and reject-before-overwriting output |

Run affected direct and LLVM semantic tests first. For code generation, preserve
none/debug/size/sanitizer policy behaviour and test A76 functionally where affected.
Keep floating-point operation order and checked-arithmetic fallbacks. Release
candidates and compiler correctness changes retain the full applicable acceptance
suite; a documentation/controller change does not require unrelated self-builds.

## Prove the assertions

- Use explicit shell failure paths for required comparisons. Apple Bash 3.2
  `set -e` did not reliably make a standalone failed `[[ ... ]]` stop a driver.
- Check programme stdout, stderr and exit status. A successful compiler process
  alone is not a semantic test. Validate leak-check output where applicable.
- Scope disassembly assertions to the actual function and intended pipeline.
  Stack-home checks must select the stack pipeline; later allocation/forwarding
  may legitimately replace loads. Callee saves are not payload spills.
- Accept equivalent ABI argument moves and disassembler branch presentation.
  Prefer instruction words/decoded operands and numeric targets over temporary
  label spelling. Prove value provenance when forwarded loads are expected.
- Use malformed real-object or independently constructed negative controls to
  prove structural assertions can fail. Keep stale-oracle failures separate from
  compiler regressions; compare unchanged predecessor output before revising one.
- Separate LLVM-built dependencies from direct programme commands in verbose
  logs. A cold static runtime may legitimately invoke `opt`/`llc`; the direct
  programme should invoke `llvm-mc`. Reject incomplete dependency log blocks.
- An unrelated baseline failure remains recorded. Do not weaken it, call it a
  passing control or repeat an entire successful family after a setup-only error.

## Measure a candidate

1. Authenticate compiler, source, fixtures, tools, flags, CPU policy and cached
   inputs. Rebuild stale producers. Run benchmarks serially, with profiling in
   separate runs. Follow the [self-build commands](../meh-bench/selfhost/README.md).
2. Compare with the immediate predecessor. Use seven alternating complete-build
   pairs or rotating baseline/direct/LLVM programme samples. Keep cold observations
   separate from warm medians; retain every sample and failed attempt.
3. Use identical active cache/output paths and separate role cache contents.
   Validate cold, warm and preparation orchestration with stub builders before
   trusting a changed harness. Source and producer closing hashes must match.
4. Prove output identity before reusing programme measurements. Record all 13
   workload outcomes individually. Identical code/data with matching inputs can
   reuse authenticated runtime controls; changed output needs fresh execution and
   size/runtime comparisons. A build-only observation is not a runtime speedup.
5. Confirm suspected regressions with 15 alternating pairs. For small unresolved
   differences extend the comparison, use constant-path/same-image controls, or
   stop the experiment. Retain outliers; do not silently discard a noisy first pair.
6. Run three fresh static self-host generations after each compiler step, at one
   consistent active cache pathname; require the normalised second/third fixpoint.
   Bump affected backend cache revisions when generated output changes.
7. Account for compiler time, compiler memory, programme runtime, programme memory
   and size independently. Promote only when correctness and measured trade-offs
   justify it; prefer clearly greater than 1% speed gains and substantial RAM gains.
   Commit each independently verified improvement with its evidence promptly.

Normalisation must be explicit and narrow. Use the existing Mach-O UUID/signature
rules; cross-builder runtime objects permit only the proved cache-key change in
the exact generated wrapper filename. Never mask instruction/data differences to
make an identity check pass. Future ELF/amd64 needs independently validated rules.

## Validate profiling before using it

Calibrate a fresh observer with a known hot/cold/idle native probe. Check the
recorded executable, target PID and exit status, missing samples, weight units
and total coverage. Exercise reader negative controls. For caller attribution,
check weight conservation and selected call sites against independent disassembly;
account for load addresses, ASLR and return-PC adjustment. ARM64's fixed-width BL
rules cannot be copied to amd64's variable-length instructions.

Profile the normal producer/runtime policy. A symbol-preserving full-runtime
build can execute different code from the normal compiler. Report root CPU,
child workers and compilation phases separately. Inclusive weights overlap and
are neither additive phase costs nor promised speedups. Refresh attribution after
retaining a change before selecting the next target.

Record executable bytes, loaded sections and fixed entry-frame sizes separately.
Measure kernel root/job peak RSS, periodic root samples, footprint and sampled
process-tree totals as different metrics. Check timestamps, PID agreement and
sample conservation when aligning phases; periodic sampling can miss short peaks.
Do not sum process peaks or label shared-page tree RSS as unique memory.
Unavailable heap counters stay unavailable, rather than being inferred from RSS.

When reducing allocation calls, also measure retained objects across small and
large allocator classes, empty/non-empty values and overlap/alias cases. The
fresh-concat experiment improved compiler time yet increased retained short-string
RSS by 31.1%; allocation count alone is insufficient evidence. Bound stress tests
and retain their termination status.

## Additional proof obligations for amd64

Transfer shared frontend/query/allocation ideas as hypotheses, with fresh amd64
measurements. Do not transfer ARM64 timing claims or assume LLVM will preserve
source-level costs. Avoid implementing transformations LLVM already performs
unless the measured benefit is in frontend work or eventual direct emission.

| Area | Port-specific checks |
| --- | --- |
| Register model | Canonical aliases, high/low subregister writes, zero-extension, flags, fixed/tied operands and caller/callee saves |
| ABI and stack | Platform calling conventions, stack alignment, red-zone/shadow-space policy, mixed GP/FP and indirect results, unwind/debug and coroutine stack boundaries |
| Selection | Immediate sign extension and range edges, shift counts, branch truth tables, multiply/subtract operand order, checked overflow and evaluation order |
| Owning-slot optimisations | Stable ownership through index/RHS evaluation, aliases/escapes, width normalisation and failure order; no removal of semantically necessary retain/release |
| Lookup caches | Exact/suffix precedence and ambiguity, qualified/generic names, misses becoming hits, descriptor identity/mutation, fresh mutable results, capacity/phase-reset fallbacks |
| Encoding and layout | Variable-length instructions, branch relaxation, addressing forms, fixup alignment/range/overflow and container-specific relocations |
| Independent reference | Family-based encode/decode/encode round trips with canonical aliases, invalid/reserved encodings and differential checks against independent assembler/disassembler tools |

Keep architecture knowledge in the shared architecture module, compiler allocation
in the compiler, and relocation records in object writers. Implement the ARM64
module independently before integration; see its [test plan](components/stdlib/arm64/README.md).
Do not introduce public language/runtime ABI changes as an optimisation shortcut.

## Avoid repeated test builds

- Run gzip once for both core backends; its helpers already own their matrices:
  `MEH_GZIP_CORE_BACKENDS='native llvm' sh tests/gzip/gzip_differential_test.sh "$MEHC"`.
  Verified consolidation reduced 34 builds to 22 without losing coroutine rows.
- Reuse a compiled return-status image across runtime worker settings when compile
  flags match (28 builds became 22). Induction/state checks share two semantic
  images and one stack object (six builds became three). Warm UBSan command
  inspection reuses an existing row (17 runtime builds became 16).
- Keep distinct backend, debug/none/aggressive, sanitizer, runtime and ABI policies.
  Similar fixture setup does not establish redundant behaviour.
- Generated `mehc test` runners are currently temporary. The scoped-close/select
  controllers are possible reuse targets, but require an explicit retained-output
  contract, multi-directory naming and failure cleanup first. Do not duplicate
  harness generation in shell just to save a build.

The [consolidation record](../meh-bench/selfhost/results/test-consolidation-2026-10-20/README.md)
retains execution counts and controller proofs. They are not wall-time percentages.

## Evidence retention

Keep concise results, limitations and maintained reproduction commands. Source
and diffs belong in Git history. Routine transcripts, generated code, profiler
dumps and temporary investigations stay outside the documentation repository.
Record new findings only when they affect an implemented contract or an open
problem. Preserve required release results without committing bulk captures.
