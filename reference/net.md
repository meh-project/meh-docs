# net

## Functions

### fn DialUDP(host:string, port:int64, timeout:int64) socket.UDPConn, error
DialUDP connects a datagram socket to one peer. The returned socket exposes
Read and Write for the connected form.
### fn ListenUDP(host:string, port:int64) socket.UDPConn, error
ListenUDP binds a datagram socket. Use ReadFrom and WriteTo for unconnected
packet exchange.
### fn ParseIP(text:string) IP, error
ParseIP parses a strict IPv4 or IPv6 literal. IPv6 accepts one ::
compression run and an embedded dotted-quad in the final position.
### fn ParseCIDR(text:string) IP, CIDR, error
ParseCIDR parses address/prefix and returns both the original address and
the canonical network. The original address is useful when a host address
is supplied alongside a network for routing decisions.
### fn Listen(host:string, port:int64, backlog:int64) Listener, error
Listen binds host:port and accepts up to backlog pending connections.
An empty host binds all local interfaces.
### fn DialFd(host:string, port:int64, timeout:int64) int64, error
DialFd resolves host and connects a TCP socket, returning the descriptor.
DNS, address construction and socket decisions all remain in Meh packages.
### fn Dial(host:string, port:int64) Conn, error
dial connects to host:port over TCP and returns a ready connection. The host
may be a DNS name or an IP literal.
### fn DialTimeout(host:string, port:int64, timeout:int64) Conn, error
dialTimeout connects with a read/write deadline in seconds; 0 leaves the OS
defaults.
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
### fn DialUnix(path:string, timeout:int64) Conn, error
DialUnix connects to a filesystem Unix-domain socket.
### fn ListenUnix(path:string, backlog:int64) Listener, error
ListenUnix binds a filesystem Unix-domain socket. Closing the listener
removes its filesystem path.
### fn QueryEscape(text:string) string
QueryEscape escapes text for safe placement in a URL query component.
### fn QueryUnescape(text:string) string, error
QueryUnescape decodes a percent- and plus-encoded query component.
### fn PathEscape(text:string) string
PathEscape escapes text for safe placement in a URL path segment.
### fn PathUnescape(text:string) string, error
PathUnescape decodes a percent-encoded URL path segment.
### fn ParseQuery(text:string) QueryValues, error
ParseQuery decodes a query string and preserves repeated keys.
### fn Parse(text:string) URL, error
Parse parses an RFC 3986 URI or URL reference.
Raw ASCII controls, spaces and DEL are rejected; percent escapes must have
two hex digits and remain intact in Path. Explicit ports must be in 1..65535.
### fn Resolve(base:string, ref:string) string, error
Resolve parses base and resolves ref against it, returning the resulting URI string.
## Methods

### Shutdown(Conn, how:int64) error
Shutdown closes one or both directions of the stream. how is 0 for
reads, 1 for writes and 2 for both directions.
### HalfCloseWrite(Conn) error
HalfCloseWrite sends the end-of-stream signal while keeping reads open.
### SetTimeout(Conn, seconds:int64) error
SetTimeout applies a read and write timeout to this connection. A zero
value restores the platform default blocking behaviour.
### SetDeadline(Conn, milliseconds:int64) error
SetDeadline bounds all reads and writes by an absolute clock() value
in milliseconds. Zero clears the deadline and restores SetTimeout.
### LocalAddr(Conn) string, int64, error
LocalAddr returns the local host address and port bound to this connection.
### PeerAddr(Conn) string, int64, error
PeerAddr returns the remote host address and port of this connection.
### IsV4(IP) bool
IsV4 reports whether this address is an IPv4 address.
### IsV6(IP) bool
IsV6 reports whether this address is an IPv6 address.
### Equal(IP, other:IP) bool
Equal reports whether self and other represent the same IP address.
### String(IP) string
String formats the address or CIDR prefix in canonical textual form.
### Network(CIDR) IP
Network returns the masked network base IP of this CIDR block.
### Prefix(CIDR) int64
Prefix returns the CIDR prefix length in bits.
### Contains(CIDR, ip:IP) bool
Contains reports whether ip falls within this CIDR network.
### String(CIDR) string
String formats the address or CIDR prefix in canonical textual form.
### Accept(Listener) Conn, error
Accept waits for and returns the next established TCP connection.
### Close(Listener) error
Close releases the listening socket.
### SetTimeout(Listener, seconds:int64) error
SetTimeout bounds an idle Accept call. It is useful for coroutine
servers that need periodic scheduler time while waiting for clients.
### Open(Listener) bool
Open reports whether the listener socket has not been closed.
### Get(QueryValues, key:string) string
Get returns the first value for key, or an empty string.
### All(QueryValues, key:string) list:string
All returns every value for key in wire order.
### Has(QueryValues, key:string) bool
Has reports whether key was present, including an empty value.
### Add(QueryValues, key:string, value:string)
Add appends a new key/value pair.
### Set(QueryValues, key:string, value:string)
Set replaces all existing values for key with value.
### Del(QueryValues, key:string)
Del removes all values associated with key.
### Encode(QueryValues) string
Encode serialises all pairs into an application/x-www-form-urlencoded query string.
### HostPort(URL) string
HostPort formats host (bracketing bare IPv6 addresses) and any explicit port.
### Authority(URL) string
Authority formats the optional userinfo and host[:port] authority component.
### String(URL) string
String reconstructs the URI/URL string from its components.
### Resolve(URL, ref:string) URL, error
Resolve resolves a relative or absolute reference against self.
## Constants

### const ResolverQueryRetries:int64
ResolverQueryRetries sets the number of DNS query retries before failure.
### const ResolverQueryTimeout:int64
ResolverQueryTimeout is the default per-query DNS timeout in seconds.
## Types

### Conn
Conn is an established TCP connection.
### IP
IP is a binary IPv4 or IPv6 address. family is 4 or 6 and the sixteen octet
fields contain validated address data. The representation is deliberately
independent of socket address layouts, so it can be used by parsers,
routers and protocol packages without exposing syscall details.
### CIDR
CIDR is a masked IPv4 or IPv6 network. network is always canonicalised,
so Contains can compare masked bytes without allocating a second address.
### Listener
Listener is a TCP socket accepting incoming connections.
### QueryPair
QueryPair is one decoded query key and value.
### QueryValues
QueryValues preserves repeated decoded query values in wire order.
### URL
URL is the parsed form of an RFC 3986 URI or URL reference.
Path remains escaped; Query contains decoded query values.
