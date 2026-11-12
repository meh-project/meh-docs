# appletools

## Functions

### fn StringProperty(data:list:byte, key:string) string, bool, error
StringProperty reads a root dictionary string from binary/XML Apple plist
metadata. Input and decoded key work are bounded to 1 MiB. Other dictionary
values are not deserialised; a present non-string field is an error.
### fn SDKDirectory(developer:string, selector:string) string, error
SDKDirectory resolves a macOS SDK name/version, or an explicit directory.
macosx selects the developer installation's MacOSX.sdk alias. Unknown named
versions never select another SDK. Paths and aliases are resolved natively.
### fn Tool(name:string) string, error
Tool resolves an Apple developer utility inside the selected toolchains,
with developer-level tools afterwards. It never launches xcrun or searches
PATH, and reports a selected configuration's errors without substitution.
### fn ToolWithSDK(name:string, selector:string) string, error
ToolWithSDK gives an explicit SDK selector precedence over SDKROOT. An empty
selector requests developer/toolchain tools without an SDK-specific override.
### fn DeveloperDirectory() string, error
DeveloperDirectory honours DEVELOPER_DIR, the system xcode-select symlink,
then the standard Xcode/Command Line Tools locations. Explicit errors never
select another installation. No developer utility is executed.
### fn ToolchainDirectories(developer:string) list:string, error
ToolchainDirectories resolves TOOLCHAINS as an ordered comma-separated list.
A missing explicit selection is an error, including within a selection list.
