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
ListenUnix binds and listens on a filesystem Unix-domain socket. Close
removes the socket path after releasing the descriptor.
### fn BindDatagram(host:string, port:int64) UDPConn, error
ListenUDP binds a UDP socket. Use ReadFrom and WriteTo to exchange packets
with arbitrary peers.
## Methods

### Read(UDPConn, data:list:byte) int64, error
Read provides a standard-library operation.
### Write(UDPConn, data:list:byte) int64, error
Write provides a standard-library operation.
### WriteTo(UDPConn, host:string, port:int64, data:list:byte) int64, error
WriteTo provides a standard-library operation.
### ReadFrom(UDPConn, data:list:byte) int64, string, int64, error
ReadFrom provides a standard-library operation.
### Close(UDPConn) error
Close provides a standard-library operation.
### Read(TCPConn, data:list:byte) int64, error
Read provides a standard-library operation.
### Write(TCPConn, data:list:byte) int64, error
Write provides a standard-library operation.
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
LocalAddr provides a standard-library operation.
### PeerAddr(TCPConn) string, int64, error
PeerAddr provides a standard-library operation.
### Close(TCPConn) error
Close provides a standard-library operation.
### Accept(UnixListener) TCPConn, error
Accept provides a standard-library operation.
### Close(UnixListener) error
Close provides a standard-library operation.
## Types

### UDPConn
UDPConn is the syscall-facing datagram socket. It owns its descriptor and
address marshaling; resolver and net provide name-resolution policy.
### TCPConn
TCPConn owns a connected stream descriptor. It is the transport primitive
shared by DNS fallback, TLS and higher-level net wrappers.
### UnixListener
UnixListener describes a standard-library data type.
