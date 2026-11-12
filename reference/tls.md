# tls

## Functions

### fn TlsServer(conn:net.Conn, config:TlsServerConfig) SecureConn, error
TlsServer performs a server handshake over an established TCP connection,
allowing protocols such as SMTP to upgrade with STARTTLS. It takes ownership
of conn and closes it on failure. It applies the configured handshake timeout
and clears that deadline on success; callers must set application deadlines.
The caller must finish plaintext framing before invoking it, without consuming
any following TLS bytes into a plaintext buffer. Listener acceptance uses the
same entry point and retains its existing behaviour.

### fn ListenTLS(host:string, port:int64, backlog:int64, config:TlsServerConfig) TlsListener, error
ListenTLS provides a standard-library operation.
### fn NewTlsCredentialsFromDER(certificateDER:list:list:byte, privateKeyDER:list:byte) TlsCredentials, error
NewTlsCredentialsFromDER parses a leaf-first DER certificate chain and an
RSA PKCS#1 or PKCS#8 private key. It verifies that the private key's public
modulus and exponent match the leaf certificate before returning.
### fn NewTlsSessionTicketStore(lifetime:int64) TlsSessionTicketStore
NewTlsSessionTicketStore creates a disabled store.  Initialise is separate
so callers can handle entropy failure during application startup.
### fn NewTlsClientSessionCache() TlsClientSessionCache
NewTlsClientSessionCache provides a standard-library operation.
### fn Tls13PSKBinder(psk:list:byte, transcript:list:byte, hash:int64) list:byte, error
Tls13PSKBinder computes the binder over the ClientHello transcript ending
immediately before the binder bytes.  Callers must pass the truncated
ClientHello hash input, as required by RFC 8446 section 4.2.11.
### fn NewTls13PSKIdentity(identity:list:byte, obfuscatedAge:int64) Tls13PSKIdentity
NewTls13PSKIdentity provides a standard-library operation.
### fn Tls13BuildPSKExtension(identities:list:Tls13PSKIdentity, binders:list:list:byte) list:byte, error
Tls13BuildPSKExtension encodes the identities and binders extension.  The
extension is required to be last in ClientHello; this helper leaves that
ordering decision to the caller.
### fn Tls13ParsePSKExtension(extension:list:byte) Tls13ParsedPSK, error
Tls13ParsePSKExtension provides a standard-library operation.
### fn Tls13GenerateMLKEM1024KeyShare() Tls13PQKeyShare, error
Tls13GenerateMLKEM1024KeyShare creates a standalone ML-KEM-1024 share.
### fn Tls13GenerateX25519MLKEM1024KeyShare() Tls13PQKeyShare, error
Tls13GenerateX25519MLKEM1024KeyShare creates a hybrid share.
### fn Tls13GenerateX25519MLKEM768KeyShare() Tls13PQKeyShare, error
Tls13GenerateX25519MLKEM768KeyShare provides a standard-library operation.
### fn Tls13NegotiateKeyExchange(offered:list:int64, supported:list:int64) int64, error
Tls13NegotiateKeyExchange selects the first locally supported offered group.
### fn Tls13EncapsulatePQKeyShare(group:int64, clientPublicKey:list:byte) Tls13PQEncapsulation, error
Tls13EncapsulatePQKeyShare encapsulates to a client's public share.
### fn Tls13DecapsulatePQKeyShare(share:Tls13PQKeyShare, serverKeyShare:list:byte) list:byte, error
Tls13DecapsulatePQKeyShare derives the client secret from a server share.
### fn NewTlsClientConfig(store:crypto.TrustStore) TlsClientConfig
NewTlsClientConfig provides a standard-library operation.
### fn TlsDialWithStore(host:string, port:int64, timeout:int64, store:crypto.TrustStore) SecureConn, error
TlsDialWithStore connects to host:port over TLS using an explicit trust
store, verifying the server certificate and hostname before returning.
### fn TlsClientWithALPN(conn:net.Conn, host:string, protocols:list:string, store:crypto.TrustStore) SecureConn, error
TlsClientWithALPN performs a TLS 1.3 client handshake over an established
connection. A nil store uses the bundled roots supplemented by the first
usable platform CA bundle; pass crypto.NewTrustStore() for an intentionally
empty store. It takes ownership of conn and closes it when initialisation or
the handshake fails. Callers that need a proxy CONNECT tunnel use this
rather than dialing the origin directly.
### fn TlsDialWithALPN(host:string, port:int64, timeout:int64, protocols:list:string, store:crypto.TrustStore) SecureConn, error
TlsDialWithALPN is the configurable client entry point. The historical
dial functions remain unchanged and send no ALPN protocols.
### fn TlsDialWithConfig(host:string, port:int64, timeout:int64, config:TlsClientConfig) SecureConn, error
TlsDialWithConfig is the opt-in TLS 1.3 client entry point. It does not
fall back to TLS 1.2 because the supplied session and authentication policy
are TLS 1.3-specific.
### fn TlsDialTimeout(host:string, port:int64, timeout:int64) SecureConn, error
TlsDialTimeout connects to host:port over TLS, verifying against the
bundled roots. The read/write deadline is in seconds; 0 leaves the OS
defaults.
### fn TlsDial(host:string, port:int64) SecureConn, error
TlsDial connects to host:port over TLS with the OS default deadline.
### fn Tls13ALPNExtension(protocols:list:string) list:byte, error
Tls13ALPNExtension provides a standard-library operation.
### fn Tls13ParseALPN(extension:list:byte) list:string, error
Tls13ParseALPN provides a standard-library operation.
### fn Tls13HasDowngradeSentinel(random:list:byte) bool
Tls13HasDowngradeSentinel provides a standard-library operation.
### fn Tls13RejectDowngrade(random:list:byte, negotiatedVersion:int64, offeredTLS13:bool) error
Tls13RejectDowngrade provides a standard-library operation.
### fn Tls13ValidateEarlyDataExtension(body:list:byte) error
Tls13ValidateEarlyDataExtension validates the empty TLS 1.3 early_data
extension used in ClientHello and EncryptedExtensions.
### fn Tls13ValidateKeyShare(group:int64, key:list:byte) error
Tls13ValidateKeyShare validates the encoded key length for a TLS 1.3 group.
Experimental post-quantum groups are accepted only when their exact wire
representation is present; unknown groups are rejected by this release.
### fn Tls13ValidateServerKeyShare(group:int64, key:list:byte) error
Tls13ValidateServerKeyShare provides a standard-library operation.
### fn Tls13BuildClientHello(host:string, protocols:list:string, share:Tls13KeyShare) list:byte, error
Tls13BuildClientHello creates a fresh, non-resumed TLS 1.3 ClientHello.
### fn Tls13StartHandshake(host:string, protocols:list:string) Tls13HandshakeState, error
Tls13StartHandshake provides a standard-library operation.
### fn Tls13AcceptServerHello(state:Tls13HandshakeState, body:list:byte) error
Tls13AcceptServerHello provides a standard-library operation.
### fn Tls13ParseServerHello(body:list:byte) Tls13ServerHello, error
Tls13ParseServerHello provides a standard-library operation.
### fn Tls13GenerateKeyShare() Tls13KeyShare, error
Tls13GenerateKeyShare provides a standard-library operation.
### fn Tls13SharedSecret(share:Tls13KeyShare, peerPublicKey:list:byte) list:byte, error
Tls13SharedSecret provides a standard-library operation.
### fn Tls13ValidateCertificateRequest(body:list:byte) error
Tls13ValidateCertificateRequest validates a TLS 1.3 CertificateRequest
body, including its context and extension lengths.
### fn Tls13SignCertificateVerify(credentials:TlsCredentials, transcriptHash:list:byte) list:byte, error
Tls13SignCertificateVerify signs the transcript using the server
CertificateVerify context.
### fn Tls13VerifyCertificateVerify(certificate:crypto.X509Certificate, transcriptHash:list:byte, signature:list:byte, server:bool) bool
Tls13VerifyCertificateVerify provides a standard-library operation.
### fn Tls13ExpandLabel(secret:list:byte, label:string, context:list:byte, length:int64) list:byte, error
Tls13ExpandLabel provides a standard-library operation.
### fn Tls13DeriveSecret(secret:list:byte, label:string, transcriptHash:list:byte) list:byte, error
Tls13DeriveSecret provides a standard-library operation.
### fn Tls13EmptyHash() list:byte
Tls13EmptyHash provides a standard-library operation.
### fn Tls13EarlySecret(ikm:list:byte) list:byte
Tls13EarlySecret provides a standard-library operation.
### fn Tls13HandshakeSecret(earlySecret:list:byte, sharedSecret:list:byte) list:byte, error
Tls13HandshakeSecret provides a standard-library operation.
### fn Tls13MasterSecret(handshakeSecret:list:byte) list:byte, error
Tls13MasterSecret provides a standard-library operation.
### fn Tls13FrameInner(content:list:byte, contentType:int64, padding:int64) list:byte, error
Tls13FrameInner adds the TLS 1.3 content-type octet and optional zero
padding to plaintext before AEAD sealing.
### fn Tls13UnframeInner(data:list:byte) list:byte, uint8, error
Tls13UnframeInner removes zero padding and returns content plus its
authenticated content type. Empty content and missing type octets fail.
### fn Tls13Nonce(iv:list:byte, sequence:int64) list:byte, error
Tls13Nonce XORs the per-record sequence number into a static AEAD IV.
### fn Tls13Seal(cipher:int64, key:list:byte, iv:list:byte, sequence:int64, contentType:int64, plaintext:list:byte) list:byte, error
Tls13Seal provides a standard-library operation.
### fn Tls13Open(cipher:int64, key:list:byte, iv:list:byte, sequence:int64, sealed:list:byte) list:byte, uint8, error
Tls13Open provides a standard-library operation.
## Methods

### ALPN(TlsServerConfig, protocols:list:string)
ALPN configures the server's preference-independent protocol set.
### Protocols(TlsServerConfig) list:string
Protocols provides a standard-library operation.
### KeyExchangeGroups(TlsServerConfig, groups:list:int64)
KeyExchangeGroups enables experimental post-quantum TLS 1.3 groups.
An empty list preserves the historical X25519-only behaviour.
### KeyExchangeGroupsValue(TlsServerConfig) list:int64
KeyExchangeGroupsValue provides a standard-library operation.
### HandshakeTimeout(TlsServerConfig, seconds:int64)
HandshakeTimeout sets the total handshake limit in seconds (default 30).
Zero explicitly disables the handshake deadline.
### SessionTickets(TlsServerConfig, store:TlsSessionTicketBackend)
SessionTickets records an explicit process-local store for the future live
resumption path. A nil store keeps resumption disabled.
### SessionTicketStore(TlsServerConfig) TlsSessionTicketBackend
SessionTicketStore provides a standard-library operation.
### RequestClientCertificate(TlsServerConfig)
RequestClientCertificate asks for a client certificate but permits an
empty Certificate message.
### RequireClientCertificate(TlsServerConfig)
RequireClientCertificate makes absence of a certificate a handshake error.
### ClientAuthentication(TlsServerConfig) int64
ClientAuthentication provides a standard-library operation.
### ClientTrustStore(TlsServerConfig, store:crypto.TrustStore)
ClientTrustStore sets the roots used to validate client certificates.
### ClientTrustStoreValue(TlsServerConfig) crypto.TrustStore
ClientTrustStoreValue provides a standard-library operation.
### EnablePostHandshakeAuthentication(TlsServerConfig)
EnablePostHandshakeAuthentication requests client authentication after
the initial handshake has completed.
### EnableEarlyData(TlsServerConfig, policy:TlsReplayPolicy) error
EnableEarlyData opts the server into TLS 1.3 early-data processing.
### ReplayPolicy(TlsServerConfig) TlsReplayPolicy
ReplayPolicy provides a standard-library operation.
### Accept(TlsListener) SecureConn, error
Accept provides a standard-library operation.
### Close(TlsListener) error
Close provides a standard-library operation.
### Open(TlsListener) bool
Open provides a standard-library operation.
### SetTimeout(TlsListener, seconds:int64) error
SetTimeout provides a standard-library operation.
### Leaf(TlsCredentials) crypto.X509Certificate
Leaf provides a standard-library operation.
### CertificateChain(TlsCredentials) list:crypto.X509Certificate
CertificateChain provides a standard-library operation.
### PrivateKey(TlsCredentials) crypto.RSAPrivateKey
PrivateKey provides a standard-library operation.
### ECDSAPrivateKey(TlsCredentials) crypto.ECDSAPrivateKey
ECDSAPrivateKey provides a standard-library operation.
### UsesECDSA(TlsCredentials) bool
UsesECDSA provides a standard-library operation.
### Ed25519PrivateKey(TlsCredentials) crypto.Ed25519PrivateKey
Ed25519PrivateKey provides a standard-library operation.
### UsesEd25519(TlsCredentials) bool
UsesEd25519 provides a standard-library operation.
### MLDSA65PrivateKey(TlsCredentials) crypto.MLDSA65PrivateKey
MLDSA65PrivateKey provides a standard-library operation.
### UsesMLDSA65(TlsCredentials) bool
UsesMLDSA65 provides a standard-library operation.
### MLDSA44PrivateKey(TlsCredentials) crypto.MLDSA44PrivateKey
MLDSA44PrivateKey provides a standard-library operation.
### UsesMLDSA44(TlsCredentials) bool
UsesMLDSA44 provides a standard-library operation.
### MLDSA87PrivateKey(TlsCredentials) crypto.MLDSA87PrivateKey
MLDSA87PrivateKey provides a standard-library operation.
### UsesMLDSA87(TlsCredentials) bool
UsesMLDSA87 provides a standard-library operation.
### Ticket(TlsSessionTicket) list:byte
Ticket provides a standard-library operation.
### PSK(TlsSessionTicket) list:byte
PSK provides a standard-library operation.
### Cipher(TlsSessionTicket) int64
Cipher provides a standard-library operation.
### Hash(TlsSessionTicket) int64
Hash provides a standard-library operation.
### Expires(TlsSessionTicket) int64
Expires provides a standard-library operation.
### EarlyDataLimit(TlsSessionTicket) int64
EarlyDataLimit provides a standard-library operation.
### SetEarlyDataLimit(TlsSessionTicket, limit:int64)
SetEarlyDataLimit provides a standard-library operation.
### Enabled(TlsSessionTicketBackend) bool
Enabled provides a standard-library operation.
### Lifetime(TlsSessionTicketBackend) int64
Lifetime provides a standard-library operation.
### Issue(TlsSessionTicketBackend, psk:list:byte, cipher:int64, hash:int64) TlsSessionTicket, error
Issue provides a standard-library operation.
### Accept(TlsSessionTicketBackend, ticket:list:byte, cipher:int64, hash:int64) TlsSessionTicket, error
Accept provides a standard-library operation.
### Consume(TlsSessionTicketBackend, ticket:list:byte, cipher:int64, hash:int64) error
Consume provides a standard-library operation.
### Enabled(TlsSessionTicketStore) bool
Enabled provides a standard-library operation.
### Lifetime(TlsSessionTicketStore) int64
Lifetime provides a standard-library operation.
### Initialise(TlsSessionTicketStore) error
Initialise provides a standard-library operation.
### Issue(TlsSessionTicketStore, psk:list:byte, cipher:int64, hash:int64) TlsSessionTicket, error
Issue provides a standard-library operation.
### Accept(TlsSessionTicketStore, ticket:list:byte, cipher:int64, hash:int64) TlsSessionTicket, error
Accept provides a standard-library operation.
### Consume(TlsSessionTicketStore, ticket:list:byte, cipher:int64, hash:int64) error
Consume provides a standard-library operation.
### Put(TlsClientSessionCache, host:string, session:TlsSessionTicket) error
Put provides a standard-library operation.
### Take(TlsClientSessionCache, host:string) TlsSessionTicket
Take provides a standard-library operation.
### Remove(TlsClientSessionCache, host:string)
Remove provides a standard-library operation.
### Put(TlsClientSessionBackend, host:string, session:TlsSessionTicket) error
Put provides a standard-library operation.
### Take(TlsClientSessionBackend, host:string) TlsSessionTicket
Take provides a standard-library operation.
### Remove(TlsClientSessionBackend, host:string)
Remove provides a standard-library operation.
### AllowEarlyData(TlsReplayPolicy, identity:list:byte, clientAddress:string, age:int64) bool
AllowEarlyData reports whether early application data is permitted.
### Identity(Tls13PSKIdentity) list:byte
Identity provides a standard-library operation.
### ObfuscatedAge(Tls13PSKIdentity) int64
ObfuscatedAge provides a standard-library operation.
### Identities(Tls13ParsedPSK) list:Tls13PSKIdentity
Identities provides a standard-library operation.
### Binders(Tls13ParsedPSK) list:list:byte
Binders provides a standard-library operation.
### Group(Tls13PQKeyShare) int64
Group provides a standard-library operation.
### PublicKey(Tls13PQKeyShare) list:byte
PublicKey provides a standard-library operation.
### ServerKeyShare(Tls13PQEncapsulation) list:byte
ServerKeyShare provides a standard-library operation.
### SharedSecret(Tls13PQEncapsulation) list:byte
SharedSecret provides a standard-library operation.
### ClientCredentials(TlsClientConfig, credentials:TlsCredentials)
ClientCredentials provides a standard-library operation.
### SessionCache(TlsClientConfig, cache:TlsClientSessionBackend)
SessionCache provides a standard-library operation.
### TrustStore(TlsClientConfig) crypto.TrustStore
TrustStore provides a standard-library operation.
### Credentials(TlsClientConfig) TlsCredentials
Credentials provides a standard-library operation.
### SessionCacheValue(TlsClientConfig) TlsClientSessionBackend
SessionCacheValue provides a standard-library operation.
### ALPN(TlsClientConfig, protocols:list:string)
ALPN provides a standard-library operation.
### Protocols(TlsClientConfig) list:string
Protocols provides a standard-library operation.
### KeyExchangeGroups(TlsClientConfig, groups:list:int64)
KeyExchangeGroups enables experimental post-quantum TLS 1.3 groups.
An empty list preserves the historical X25519-only behaviour.
### KeyExchangeGroupsValue(TlsClientConfig) list:int64
KeyExchangeGroupsValue provides a standard-library operation.
### EnableEarlyData(TlsClientConfig, source:fn:>list:byte;error) error
EnableEarlyData supplies one-shot application bytes for TLS 1.3 0-RTT.
### EarlyDataSource(TlsClientConfig) fn:>list:byte;error
EarlyDataSource provides a standard-library operation.
### SelectedProtocol(SecureConn) string
SelectedProtocol returns the ALPN protocol selected during the handshake.
### Resumed(SecureConn) bool
Resumed reports whether this connection used an accepted TLS 1.3 PSK.
### EarlyDataAccepted(SecureConn) bool
EarlyDataAccepted reports whether this connection accepted TLS 1.3 early data.
### Shutdown(SecureConn, how:int64) error
Shutdown closes one or both directions of the underlying stream. how is
0 for reads, 1 for writes and 2 for both directions.
### HalfCloseWrite(SecureConn) error
HalfCloseWrite sends the write-side end-of-stream signal while keeping
the read side available for the peer's final response.
### LocalAddr(SecureConn) string, int64, error
LocalAddr provides a standard-library operation.
### PeerAddr(SecureConn) string, int64, error
PeerAddr provides a standard-library operation.
### Random(Tls13ServerHello) list:byte
Random provides a standard-library operation.
### Cipher(Tls13ServerHello) int64
Cipher provides a standard-library operation.
### PeerKey(Tls13ServerHello) list:byte
PeerKey provides a standard-library operation.
### KeyGroup(Tls13ServerHello) int64
KeyGroup provides a standard-library operation.
### SelectedPSK(Tls13ServerHello) int64
SelectedPSK provides a standard-library operation.
### ClientHello(Tls13HandshakeState) list:byte
ClientHello provides a standard-library operation.
### ServerHello(Tls13HandshakeState) Tls13ServerHello
ServerHello provides a standard-library operation.
### HandshakeSecret(Tls13HandshakeState) list:byte
HandshakeSecret provides a standard-library operation.
### TranscriptHash(Tls13HandshakeState) list:byte
TranscriptHash provides a standard-library operation.
### PrivateKey(Tls13KeyShare) list:byte
PrivateKey provides a standard-library operation.
### PublicKey(Tls13KeyShare) list:byte
PublicKey provides a standard-library operation.
## Constants

### const TLSCipherAES128GCM:int64
TLSCipherAES128GCM is the TLS 1.2 cipher suite id for ECDHE-RSA with
AES-128-GCM.
### const TLSCipherChaCha20:int64
TLSCipherChaCha20 is the TLS 1.2 cipher suite id for ECDHE-RSA with
ChaCha20-Poly1305.
### const TLSRecordChangeCipherSpec:int64
TLSRecordChangeCipherSpec is the change_cipher_spec record type.
### const TLSRecordAlert:int64
TLSRecordAlert is the alert record type.
### const TLSRecordHandshake:int64
TLSRecordHandshake is the handshake record type.
### const TLSRecordApplicationData:int64
TLSRecordApplicationData is the application_data record type.
### const TlsClientAuthNone:int64
TlsClientAuthNone identifies a standard-library constant.
### const TlsClientAuthRequest:int64
TlsClientAuthRequest identifies a standard-library constant.
### const TlsClientAuthRequire:int64
TlsClientAuthRequire identifies a standard-library constant.
### const TLS13GroupMLKEM1024:int64
MLKEM1024 uses the assigned TLS Supported Group identifier. The hybrid
implementation is not one of the currently assigned X25519/ML-KEM groups,
so it remains private-use until its exact standardised construction lands.
### const TLS13GroupX25519MLKEM1024:int64
TLS13GroupX25519MLKEM1024 identifies a standard-library constant.
### const TLS13GroupX25519MLKEM768:int64
TLS13GroupX25519MLKEM768 identifies a standard-library constant.
### const RootBundle:string
Bundled root certificates (PEM), the default trust store.
### const TLS13CipherAES128GCM:int64
TLS13CipherAES128GCM identifies a standard-library constant.
### const TLS13CipherAES256GCM:int64
TLS13CipherAES256GCM identifies a standard-library constant.
### const TLS13CipherChaCha20Poly1305:int64
TLS13CipherChaCha20Poly1305 identifies a standard-library constant.
### const TLS13MaxEarlyData:int64
TLS13MaxEarlyData identifies a standard-library constant.
### const TLS13Version:int64
TLS13Version identifies a standard-library constant.
### const TLS12Version:int64
TLS12Version identifies a standard-library constant.
## Types

### SocketBuffer
SocketBuffer wraps a net.Conn so a record can be read in several TCP reads
without losing any bytes that arrived ahead of the record boundary.
### RecordCipher
RecordCipher carries the negotiated keys and the per-direction sequence
numbers. readEncrypted and writeEncrypted switch the layer into AEAD mode
after each side's ChangeCipherSpec.
### TlsServerConfig
TlsServerConfig configures TLS 1.3 and TLS 1.2 server handshakes.
### TlsServerState
TlsServerState describes a standard-library data type.
### TlsListener
TlsListener accepts and completes TLS handshakes before returning secure
connections to the caller.
### TlsCredentials
TlsCredentials contains a validated RSA certificate chain and its matching
private key. PEM and filesystem loading deliberately remain outside this
protocol-facing object.
### TlsSessionTicket
TlsSessionTicket describes a standard-library data type.
### TlsSessionTicketBackend
TlsSessionTicketBackend is the persistence boundary for TLS 1.3 tickets.
Implementations must authenticate ticket bytes and enforce expiry before
returning a session. Consume applies deployment-specific single-use policy
after the PSK binder has been verified.
### TlsSessionTicketStore
TlsSessionTicketStore protects tickets with a random AES-256-GCM key.  The
key and used-ticket set live only for this process. Accept validates a
ticket; Consume marks it used after the PSK binder has been verified.
### TlsClientSessionCache
TlsClientSessionCache describes a standard-library data type.
### TlsClientSessionBackend
TlsClientSessionBackend permits a caller to share client sessions across
processes or machines. Take must return nil for expired or invalid entries.
### TlsReplayPolicy
TlsReplayPolicy decides whether a PSK identity may send TLS 1.3 early data.
Implementations must provide their own durable replay tracking.
### Tls13PSKIdentity
Tls13PSKIdentity describes a standard-library data type.
### Tls13ParsedPSK
Tls13ParsedPSK describes a standard-library data type.
### Tls13PQKeyShare
Tls13PQKeyShare describes a standard-library data type.
### Tls13PQEncapsulation
Tls13PQEncapsulation describes a standard-library data type.
### TlsClientConfig
TlsClientConfig contains opt-in state for features that are not part of
the historical dial signatures. The existing TlsDial* functions continue
to use a fresh handshake and keep these options disabled.
### SecureConn
SecureConn is a verified TLS connection. It owns the TCP socket, the record
buffer and the record cipher, and pages decrypted application data to its
caller in read() calls.
### Tls13LiveState
Tls13LiveState describes a standard-library data type.
### HandshakeState
HandshakeState carries everything the client handshake needs across its
records and messages.
### Tls13ServerHello
Tls13ServerHello describes a standard-library data type.
### Tls13HandshakeState
Tls13HandshakeState describes a standard-library data type.
### Tls13KeyShare
Tls13KeyShare describes a standard-library data type.
