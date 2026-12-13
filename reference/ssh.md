# ssh

## Functions

### fn DialAgent() AgentClient, error
DialAgent connects to the ssh-agent socket named by SSH_AUTH_SOCK.
### fn Dial(host:string, port:int64, cfg:ClientConfig) Client, error
Dial connects to host:port over TCP, completes SSH-2 key exchange and
host-key verification, authenticates, and returns an active Client.
### fn HMACSHA1(key:list:byte, message:list:byte) list:byte
HMACSHA1 computes the 20-byte RFC 2104 HMAC-SHA1 tag.
### fn ParseKnownHosts(data:list:byte) KnownHosts
ParseKnownHosts parses known_hosts bytes into a KnownHosts set.
### fn LoadDefaultKnownHosts() KnownHosts
LoadDefaultKnownHosts loads ~/.ssh/known_hosts and /etc/ssh/ssh_known_hosts
when present. Missing files are silently skipped.
### fn NewEd25519PrivateKeyFromSeed(seed:list:byte) crypto.Ed25519PrivateKey, error
NewEd25519PrivateKeyFromSeed constructs a crypto.Ed25519PrivateKey from a
raw 32-byte Ed25519 seed by wrapping it in the fixed 16-byte PKCS#8 v1
header (RFC 8410).
### fn ParseOpenSSHPrivateKey(pemText:string) PrivateKey, error
ParseOpenSSHPrivateKey parses an unencrypted `openssh-key-v1` PEM private
key file (currently supporting ssh-ed25519). Encrypted keys return an error
indicating that ssh-agent should be used.
### fn LoadOpenSSHPrivateKey(path:string) PrivateKey, error
LoadOpenSSHPrivateKey reads and parses an OpenSSH private key file from disk.
### fn EncodeEd25519Blob(rawPub:list:byte) list:byte, error
EncodeEd25519Blob builds the SSH wire blob for a 32-byte Ed25519 public key.
### fn ParsePublicKeyBlob(blob:list:byte) PublicKey, error
ParsePublicKeyBlob decodes an SSH wire-format public key blob.
### fn ParseAuthorizedKey(line:string) PublicKey, error
ParseAuthorizedKey parses an OpenSSH authorized_keys / *.pub line
(`<type> <base64-blob> [comment]`).
### fn AppendU32(out:list:byte, value:int64)
AppendU32 appends a big-endian uint32 to out.
### fn AppendBytes(out:list:byte, data:list:byte)
AppendBytes appends an SSH length-prefixed byte string (uint32 len + bytes).
### fn AppendString(out:list:byte, s:string)
AppendString appends an SSH length-prefixed UTF-8/ASCII string.
### fn ReadU32(data:list:byte, offset:int64) int64, int64, error
ReadU32 reads a big-endian uint32 at offset, returning value and next offset.
### fn ReadBytes(data:list:byte, offset:int64) list:byte, int64, error
ReadBytes reads an SSH length-prefixed byte slice at offset.
### fn ReadString(data:list:byte, offset:int64) string, int64, error
ReadString reads an SSH length-prefixed string at offset.
## Methods

### Close(AgentClient) error
### Identities(AgentClient) list:keyfile.PublicKey, error
Identities lists public keys currently loaded in ssh-agent.
### Sign(AgentClient, pubBlob:list:byte, data:list:byte, flags:int64) list:byte, error
Sign requests ssh-agent to sign data using the key identified by pubBlob.
### Close(Client) error
### NewSession(Client) Session, error
NewSession opens a new SSH "session" channel for command execution.
### Start(Session, command:string) error
Start executes command on the remote host over this session channel.
### Write(Session, data:list:byte) error
Write sends data to the remote process's stdin.
### CloseWrite(Session) error
CloseWrite sends SSH_MSG_CHANNEL_EOF to signal stdin EOF to the remote.
### ReadChunk(Session) list:byte, bool, error
ReadChunk reads the next stdout chunk from the remote process.
Returns (data, eof, error). Stderr is captured in self.stderrBuf.
### Close(Session) error
### Parse(KnownHosts, data:list:byte)
Parse appends entries from raw known_hosts content.
### LoadFile(KnownHosts, path:string) error
LoadFile loads entries from path if it exists.
### MatchHost(KnownHosts, host:string, port:int64, key:PublicKey) string
MatchHost checks host:port and key against known_hosts.
Returns "match", "mismatch", "revoked", or "unknown".
### Sign(PrivateKey, message:list:byte) list:byte, error
Sign signs message and returns the SSH wire-format signature blob
(`string(algorithm) + string(signature)`).
### Equal(PublicKey, other:PublicKey) bool
Equal reports whether two public keys have identical wire blobs.
### FingerprintSHA256(PublicKey) string
FingerprintSHA256 returns the OpenSSH-style "SHA256:<base64>" fingerprint.
### Verify(PublicKey, message:list:byte, sigBlob:list:byte) bool
Verify checks an SSH wire-format signature blob against message.
Supports ssh-ed25519, rsa-sha2-256, and rsa-sha2-512.
### VerifyWithAlgorithm(PublicKey, expectedAlg:string, message:list:byte, sigBlob:list:byte) bool
VerifyWithAlgorithm checks an SSH wire-format signature blob against
message and, when expectedAlg is non-empty, requires the signature
algorithm (and host key type) to match the negotiated algorithm.
## Types

### AgentClient
AgentClient communicates with an OpenSSH ssh-agent over a Unix domain socket.
### ClientConfig
ClientConfig configures an SSH-2 client connection.
### Client
Client is an authenticated SSH-2 client connection.
### Session
Session represents an SSH exec channel with bidirectional stdin/stdout.
### KnownHostEntry
KnownHostEntry represents one parsed line from an OpenSSH known_hosts file.
### KnownHosts
KnownHosts stores parsed known_hosts entries for host-key verification.
### PrivateKey
PrivateKey holds a parsed OpenSSH private key capable of signing SSH payloads.
### PublicKey
PublicKey represents an SSH public key in canonical wire format.
### Transport
Transport manages an SSH-2 binary packet stream over a TCP connection.
