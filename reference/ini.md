# ini

## Functions

### fn Parse(text:string) Config, error
Parse parses an INI document. Comments begin with # or ; after optional
leading whitespace. A non-comment property must contain an equals sign.
### fn Load(path:string) Config, error
Load reads and parses an INI file.
## Methods

### GetString(Config, section:string, key:string, fallback:string) string
GetString returns the first matching value, or fallback when absent.
### GetBool(Config, section:string, key:string, fallback:bool) bool
GetBool returns a parsed boolean, or fallback for an absent or invalid
value. Accepted values are true/false, yes/no and 1/0.
### GetInt(Config, section:string, key:string, fallback:int64) int64
GetInt returns a parsed base-10 or prefixed integer, or fallback when
the value is absent or invalid.
### GetFloat(Config, section:string, key:string, fallback:float64) float64
GetFloat returns a parsed floating-point value, or fallback when the
value is absent or invalid.
### Set(Config, section:string, key:string, value:string) error
Set replaces the first matching property or appends a new property.
### Add(Config, section:string, key:string, value:string) error
Add always appends another property with the supplied key.
### SetBool(Config, section:string, key:string, value:bool) error
SetBool stores a canonical boolean value.
### SetInt(Config, section:string, key:string, value:int64) error
SetInt stores a decimal integer value.
### SetFloat(Config, section:string, key:string, value:float64) error
SetFloat stores a shortest-round-trip floating-point value.
### Marshal(Config) string
Marshal returns the document in deterministic insertion order.
### Save(Config, path:string) error
Save writes the document with normal user-file permissions.
## Types

### Entry
Entry is one key/value pair. Repeated keys are represented by repeated
entries rather than being silently discarded.
### Section
Section is an ordered collection of properties with one section name.
### Config
Config is an ordered INI document. Properties before the first section are
held in properties; sections are held in the order they were encountered.
