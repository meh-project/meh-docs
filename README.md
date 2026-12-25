# Meh documentation

The language specification and user documentation for the [Meh compiler](../meh/README.md).
The compiler builds and installs independently of this repository.

- [Specification](spec.md), [memory model](memory.md) and [modules](module-system.md)
- [Getting started](getting-started.md), [tutorial](tutorial/index.md) and [library reference](reference/index.md)
- [Raw memory](raw-memory.md), [script support](script-support.md), [TLS](tls.md) and [security requirements](security.md)
- [Project goals](goals.md), [backend guide](darwin-arm64-backend.md) and [release checklist](RELEASING.md)
- [Component guides](components/README.md) and [current compiler findings](compiler-status.md)
- [Release history](changelog/historical.md), [v0.75.0](changelog/v0.75.0.md), [v0.76.0](changelog/v0.76.0.md), [v0.77.0](changelog/v0.77.0.md), [v0.78.0](changelog/v0.78.0.md), [v0.79.0](changelog/v0.79.0.md), [v0.80.0](changelog/v0.80.0.md), [v0.81.0](changelog/v0.81.0.md), [v0.82.0](changelog/v0.82.0.md), [v0.82.1](changelog/v0.82.1.md), [v0.82.2](changelog/v0.82.2.md), [v0.83.0](changelog/v0.83.0.md), [v0.86.0](changelog/v0.86.0.md), [v0.87.0](changelog/v0.87.0.md), [v0.87.1](changelog/v0.87.1.md), [v0.88.0](changelog/v0.88.0.md), [v0.89.0](changelog/v0.89.0.md), [v0.89.1](changelog/v0.89.1.md), [v0.91.1](changelog/v0.91.1.md), [v0.92.0](changelog/v0.92.0.md), [v0.92.1](changelog/v0.92.1.md), [v0.92.2](changelog/v0.92.2.md) and [v0.93.0](changelog/v0.93.0.md)

Keep `meh`, `meh-docs`, `meh-tests`, `meh-bench` and `meh-bootstrap` as sibling
checkouts when following development and release links. Compiler implementation
work belongs in its own TODO.md. Record concise findings and useful maintained
reproduction commands; keep routine logs, generated captures and temporary
investigations outside this repository.

## Standard-library reference

The current reference matches compiler/stdlib revision `2e05c217`. Generate it
from matching compiler and standard-library sources:

```sh
mehc build scripts/generate-reference.meh --stdlib ../meh/stdlib -o /tmp/meh-reference
/tmp/meh-reference ../meh/stdlib reference
rm /tmp/meh-reference
```

Edit source documentation comments in the compiler repository. Keep longer
explanations in the tutorials or guides. Check local links and anchors with
`mehc script scripts/check-links.meh`.

## Release note helper

```sh
mehc build scripts/concat-releases.meh --stdlib ../meh/stdlib -o /tmp/meh-concat-releases
sh scripts/concat-releases-test.sh /tmp/meh-concat-releases
/tmp/meh-concat-releases /tmp/release-notes.md
rm /tmp/meh-concat-releases
```

An optional second argument selects the release directory. Otherwise the helper
uses `MEH_DOCS_ROOT/changelog` when set, or checkout-local `changelog`. It emits
the historical summary followed by versioned notes in ascending version order.

## Release documentation

Tag documentation with the matching compiler release version. The `v0.76.0` tag
preserves a cleaned snapshot of its original documentation; the main branch
includes later changes. Creating or pushing a new release requires an explicit
operator decision.

Licensed under the [MIT licence](LICENSE).
