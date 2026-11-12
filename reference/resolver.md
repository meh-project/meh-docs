# resolver

## Functions

### fn Resolve(host:string) list:string, error
Resolve returns numeric IPv4/IPv6 candidates in resolver order. Numeric
literals are accepted without touching the configured DNS servers.
### fn ResolveAt(host:string, server:string, port:int64) list:string, error
ResolveAt resolves host through one explicit numeric DNS server and port.
It is useful for applications with a private resolver and for deterministic
resolver tests; search-domain expansion is intentionally left to Resolve.
### fn LookupIP(host:string) list:string, error
LookupIP is the explicit spelling for callers that want to document that
the result contains address literals rather than host names.
## Constants

### const ResolverQueryRetries:int64
ResolverQueryRetries sets the number of DNS query retries before failure.
### const ResolverQueryTimeout:int64
ResolverQueryTimeout identifies a standard-library constant.
