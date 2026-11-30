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
### fn DialUnix(path:string, timeout:int64) Conn, error
DialUnix connects to a filesystem Unix-domain socket.
### fn ListenUnix(path:string, backlog:int64) Listener, error
ListenUnix binds a filesystem Unix-domain socket. Closing the listener
removes its filesystem path.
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
LocalAddr provides a standard-library operation.
### PeerAddr(Conn) string, int64, error
PeerAddr provides a standard-library operation.
### IsV4(IP) bool
IsV4 provides a standard-library operation.
### IsV6(IP) bool
IsV6 provides a standard-library operation.
### Equal(IP, other:IP) bool
Equal provides a standard-library operation.
### String(IP) string
String provides a standard-library operation.
### Network(CIDR) IP
Network provides a standard-library operation.
### Prefix(CIDR) int64
Prefix provides a standard-library operation.
### Contains(CIDR, ip:IP) bool
Contains provides a standard-library operation.
### String(CIDR) string
String provides a standard-library operation.
### Accept(Listener) Conn, error
Accept waits for and returns the next established TCP connection.
### Close(Listener) error
Close releases the listening socket.
### SetTimeout(Listener, seconds:int64) error
SetTimeout bounds an idle Accept call. It is useful for coroutine
servers that need periodic scheduler time while waiting for clients.
### Open(Listener) bool
Open provides a standard-library operation.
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
