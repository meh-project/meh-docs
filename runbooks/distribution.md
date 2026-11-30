# Distribution and signing

Keep clean sibling checkouts named `meh` and `meh-docs`, with their GitHub repositories configured as `origin`. Run the coordinator from Meh on macOS 15 or later with Xcode command-line tools, Go, Ruby, GitHub CLI and a working `mehc`. The packaging driver resolves the target sysroots through its toolchain plugins.

## Local packages

`./package` builds seven compiler archives under `dist/`, matching versioned runtime archives and Unix runtime installer scripts under `dist/libraries/`, and the documentation archive under `../meh-docs/dist/`. Run `./package` in meh-docs to build only the guides and generated reference. Each target uses the same UTC build date. The documentation manifest records the compiler version and both Git revisions.

A clean tagged compiler reports `mehc vX.Y.Z`. Development builds append the first eight characters of the commit ID and the UTC date. Builds before a release tag use the prefix `dev`. Builds without Git history report `dev`.

## Release a version

Run `./release vX.Y.Z` for the explicitly selected version. This creates or reuses both annotated local tags, even when the docs commit also carries an earlier tag. It builds the archives and both native Mac installers, runs acceptance, checks both remote tags, and publishes one release at [Meh releases](https://github.com/meh-project/meh/releases). Earlier unpaired tag histories remain historical.

Set `MEH_SIGNING_IDENTITY` to the Developer ID Application identity, `MEH_INSTALLER_IDENTITY` to the corresponding Installer identity, and `MEH_TEAM_ID` to their Apple team. Configure a notarytool Keychain profile named `Meh`, or set `MEH_NOTARY_PROFILE` to its name. Apple signing tools and the authenticated GitHub CLI retrieve their own credentials. The cold static build comparison accepts a matching pinned compiler via `MEH_BASELINE_BUILDER` and builds one locally by default.

Each installer contains binaries and libraries from the corresponding compiler archive, individually signed with Developer ID. Its components install at `/usr/local/meh` and add `/etc/paths.d/meh`. Acceptance checks the package signature, team, Gatekeeper decision, stapled ticket, scripts, and signed payload against the archive.

## Verify or resume

Run `./publish --check vX.Y.Z` in Meh to check both clean tagged revisions and local assets. Keep only the selected release's assets in the distribution directories. The separately versioned VSIX can remain in Meh's `dist/`.

Run `./publish vX.Y.Z` from either checkout when both annotated tags are already on their remotes. Publication checks all assets, generates one `SHA256SUMS`, uploads missing files to a draft, and verifies every remote name, size and SHA-256 before making it public. The release notes identify both commits. Retry `./release vX.Y.Z` after an interrupted tag push and `./publish vX.Y.Z` after an interrupted upload. A conflicting tag or asset stops the operation and identifies the expected value.
