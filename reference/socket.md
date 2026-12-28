# socket

## Functions

### fn OpenDatagram(host:string, port:int64, timeout:int64) UDPConn, error
DialUDP creates a connected UDP socket. A connected datagram socket can use
Read and Write and receives the kernel's normal ICMP error reporting.
### fn OpenStream(host:string, port:int64, timeout:int64) TCPConn, error
OpenStream connects a numeric address without importing resolver policy.
Name resolution belongs to resolver and net; TLS and DNS fallback pass the
numeric candidates they already selected.
### fn OpenUnix(path:string, timeout:int64) TCPConn, error
OpenUnix connects a stream to a filesystem Unix-domain socket.
### fn ListenUnixSocket(path:string, backlog:int64) UnixListener, error
ListenUnixSocket binds and listens on a filesystem Unix-domain socket. Close
removes the socket path after releasing the descriptor.
### fn BindDatagram(host:string, port:int64) UDPConn, error
BindDatagram binds a UDP socket. Use ReadFrom and WriteTo to exchange packets
with arbitrary peers.
## Methods

### Read(UDPConn, data:list:byte) int64, error
Read receives up to len(data) bytes from the socket.
### Write(UDPConn, data:list:byte) int64, error
Write transmits data over the socket and returns the bytes written.
### WriteTo(UDPConn, host:string, port:int64, data:list:byte) int64, error
WriteTo sends a datagram to host:port and returns the bytes written.
### ReadFrom(UDPConn, data:list:byte) int64, string, int64, error
ReadFrom receives one datagram into data and returns (bytes, host, port, error).
### Close(UDPConn) error
Close releases the underlying socket descriptor.
### Read(TCPConn, data:list:byte) int64, error
Read receives up to len(data) bytes from the socket.
### Write(TCPConn, data:list:byte) int64, error
Write transmits data over the socket and returns the bytes written.
### WriteAll(TCPConn, data:list:byte) error
WriteAll handles short stream writes and returns only after the entire
buffer has been accepted by the kernel.
### ReadExact(TCPConn, data:list:byte, count:int64) int64, error
ReadExact fills exactly the requested number of bytes unless the peer
closes the stream first.
### Shutdown(TCPConn, how:int64) error
Shutdown closes one or both directions of the stream. how is 0 for
reads, 1 for writes and 2 for both directions.
### HalfCloseWrite(TCPConn) error
HalfCloseWrite sends the end-of-stream signal while keeping reads open.
### LocalAddr(TCPConn) string, int64, error
LocalAddr returns the local address and port bound to this socket.
### PeerAddr(TCPConn) string, int64, error
PeerAddr returns the remote address and port of this socket.
### Close(TCPConn) error
Close releases the underlying socket descriptor.
### Accept(UnixListener) TCPConn, error
Accept blocks until a client connects and returns the new stream socket.
### Close(UnixListener) error
Close releases the underlying socket descriptor.
## Types

### UDPConn
UDPConn is the syscall-facing datagram socket. It owns its descriptor and
address marshaling; resolver and net provide name-resolution policy.
### TCPConn
TCPConn owns a connected stream descriptor. It is the transport primitive
shared by DNS fallback, TLS and higher-level net wrappers.
### UnixListener
UnixListener accepts incoming stream connections on a Unix-domain socket.
