# Contributing to meh-docs

Documentation fixes, clarifications, and examples are welcome.

## Notes

* `reference/` is generated from the standard library in [`meh-project/meh`](https://github.com/meh-project/meh) via `scripts/generate-reference.meh`. Prefer editing the doc comments in `meh/stdlib/` for API reference changes, or regenerating `reference/` alongside them.
* Hand-written guides, `spec.md`, and `README.md` can be edited directly here.
* Run `./package --check` (with a sibling `../meh` checkout) before opening a pull request.
