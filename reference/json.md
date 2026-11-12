# json

## Functions

### fn NewNull() JsonValue
NewNull returns a JsonValue representing the JSON null literal.
### fn NewBool(value:bool) JsonValue
NewBool returns a JsonValue wrapping value.
### fn NewNumber(value:float64) JsonValue
NewNumber returns a JsonValue wrapping value.
### fn NewString(value:string) JsonValue
NewString returns a JsonValue wrapping value.
### fn NewArray() JsonValue
NewArray returns an empty JSON array value.
### fn NewObject() JsonValue
NewObject returns an empty JSON object value.
### fn Marshal(v:JsonValue) string
Marshal serialises a JsonValue to compact JSON text. Number values must be
finite float64 values, and strings and object keys must contain valid UTF-8.
Values must form an acyclic graph. Invalid inputs terminate with a diagnostic.
### fn Parse(text:string) JsonValue, error
Parse reads a JSON document and returns its root value, or a JsonNull value
with a non-nil error when the document is malformed.
Strings must contain valid Unicode. Numbers round to float64; overflow
returns an error, while underflow may produce signed zero.
## Methods

### IsNull(JsonValue) bool
IsNull reports whether the value is the JSON null literal.
### IsBool(JsonValue) bool
IsBool reports whether the value is a boolean.
### IsNumber(JsonValue) bool
IsNumber reports whether the value is a number.
### IsString(JsonValue) bool
IsString reports whether the value is a string.
### IsArray(JsonValue) bool
IsArray reports whether the value is an array.
### IsObject(JsonValue) bool
IsObject reports whether the value is an object.
### Bool(JsonValue) bool
Bool returns the value as a bool; undefined unless IsBool() is true.
### Num(JsonValue) float64
Num returns the value as a float64; undefined unless IsNumber() is true.
### Str(JsonValue) string
Str returns the value as a string; undefined unless IsString() is true.
### Len(JsonValue) int64
Len returns the number of elements for an array or object, and zero otherwise.
### At(JsonValue, index:int64) JsonValue
At returns the array element at index, or JsonNull when out of range.
### Get(JsonValue, key:string) JsonValue
Get returns the object value stored under key, or JsonNull when absent.
### Set(JsonValue, key:string, val:JsonValue)
Set stores val under key, replacing an existing value or appending it.
### Append(JsonValue, val:JsonValue)
Append adds val to the end of an array value; no-op otherwise.
## Types

### JsonKind
### JsonKeyValue
JsonKeyValue is one object member, keeping the key order stable.
### JsonValue
JsonValue is a parsed JSON value of one of the JsonKind kinds.
