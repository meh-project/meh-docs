# toolchain

## Functions

### fn ParseAPKIndexVersions(indexText:string) map:string:string
ParseAPKIndexVersions parses an Alpine APKINDEX file and returns a map of
package name (P:) to package version (V:).
### fn CacheRoot() string
CacheRoot resolves the shared plugin/sysroot cache directory:
MEH_PLUGIN_DIR, else MEH_CACHE_DIR/plugins, else XDG_CACHE_HOME/meh/plugins,
else ~/.cache/meh/plugins, else a temporary directory.
### fn Installed(id:string) string, string
Installed returns the active installation directory and version for id, or
("", "") when the component is not installed or its manifest is invalid.
Reinstalls publish immutable generations so an in-flight lookup keeps its
sysroot intact.
### fn InstalledVersion(id:string) string
InstalledVersion returns the installed version of id, or "" if not installed.
### fn HasCHeaders(dir:string) bool
HasCHeaders reports whether dir contains target C library headers.
### fn HasLinuxHeaders(dir:string) bool
HasLinuxHeaders reports whether dir contains Linux UAPI kernel headers.
### fn ResolveSysroot(target:string, explicitSysroot:string) string, string, error
ResolveSysroot discovers an already-installed sysroot from the shared cache
without performing any network activity. An explicit sysroot always wins.
Returns (sysrootPath, toolchainID, err). When a known toolchain is missing,
toolchainID is populated so callers can prompt or print an install hint.
### fn Download(url:string, sha256Hex:string, dest:string) error
Download streams url to dest through the internal HTTP client, verifying
sha256Hex when non-empty. A same-directory temporary file keeps any existing
destination intact until the download has been verified and renamed.
### fn SHA256File(path:string) string, error
SHA256File streams path and returns its lowercase hexadecimal SHA-256 digest.
### fn HostPlatform() string
HostPlatform returns the normalised host platform string (for example
"darwin-arm64" or "linux-x86_64") used to select host-specific tool assets.
### fn Install(id:string, opts:InstallOptions) string, bool, error
Install downloads, verifies, extracts, and publishes the toolchain identified
by id into the shared cache. It returns (installedDir, alreadyInstalled, err).
### fn Remove(id:string) bool, error
Remove deletes an installed toolchain from the shared cache. Returns true if
a toolchain was removed, or false when it was not installed.
### fn Clear() error
Clear removes all cached toolchains from CacheRoot().
### fn Catalog() list:Spec
Catalog returns the bundled list of downloadable sysroot and toolchain specs.
### fn Find(id:string) Spec, bool
Find looks up a component by id in the bundled catalogue.
### fn IDForTarget(target:string) string
IDForTarget maps a target triple or os/arch shorthand to its matching cached
toolchain id. Linux glibc targets (*-linux-gnu) intentionally return "" so a
musl sysroot is never silently substituted for glibc.
## Types

### HostAsset
HostAsset pairs a host platform identifier (for example "darwin-arm64") with
the download URL and SHA-256 digest for that host.
### Spec
Spec describes a downloadable sysroot or toolchain component in the shared
catalogue.
### InstallOptions
InstallOptions customises a toolchain installation. Leaving url and sha256
empty uses the catalogue defaults.
