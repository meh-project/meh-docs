# tls

## Functions

### fn NewTlsCredentialsFromDER(certificateDER:list:list:byte, privateKeyDER:list:byte) TlsCredentials, error
NewTlsCredentialsFromDER parses a leaf-first DER certificate chain and an
RSA PKCS#1 or PKCS#8 private key. It verifies that the private key's public
modulus and exponent match the leaf certificate before returning.
### fn Tls13GenerateMLKEM1024KeyShare() Tls13PQKeyShare, error
Tls13GenerateMLKEM1024KeyShare creates a standalone ML-KEM-1024 share.
### fn Tls13GenerateX25519MLKEM1024KeyShare() Tls13PQKeyShare, error
Tls13GenerateX25519MLKEM1024KeyShare creates a hybrid share.
### fn Tls13GenerateX25519MLKEM768KeyShare() Tls13PQKeyShare, error
Tls13GenerateX25519MLKEM768KeyShare generates a fresh X25519MLKEM768 client key share.
### fn Tls13NegotiateKeyExchange(offered:list:int64, supported:list:int64) int64, error
Tls13NegotiateKeyExchange selects the first locally supported offered group.
### fn Tls13EncapsulatePQKeyShare(group:int64, clientPublicKey:list:byte) Tls13PQEncapsulation, error
Tls13EncapsulatePQKeyShare encapsulates to a client's public share.
### fn Tls13DecapsulatePQKeyShare(share:Tls13PQKeyShare, serverKeyShare:list:byte) list:byte, error
Tls13DecapsulatePQKeyShare derives the client secret from a server share.
### fn TlsServer(conn:net.Conn, config:TlsServerConfig) SecureConn, error
TlsServer upgrades an established connection using the configured server
credentials. It takes ownership of conn and closes it on failure. On success
the handshake deadline is cleared; callers must set application deadlines.
Callers must finish plaintext framing before invoking this function.
### fn ListenTLS(host:string, port:int64, backlog:int64, config:TlsServerConfig) TlsListener, error
ListenTLS binds host:port and returns a TLS 1.3 listener using config.
### fn NewTlsSessionTicketStore(lifetime:int64) TlsSessionTicketStore
NewTlsSessionTicketStore creates a disabled store.  Initialise is separate
so callers can handle entropy failure during application startup.
### fn NewTlsClientSessionCache() TlsClientSessionCache
NewTlsClientSessionCache constructs an empty in-memory client session cache.
### fn Tls13PSKBinder(psk:list:byte, transcript:list:byte, hash:int64) list:byte, error
Tls13PSKBinder computes the binder over the ClientHello transcript ending
immediately before the binder bytes.  Callers must pass the truncated
ClientHello hash input, as required by RFC 8446 section 4.2.11.
### fn NewTls13PSKIdentity(identity:list:byte, obfuscatedAge:int64) Tls13PSKIdentity
NewTls13PSKIdentity constructs a Tls13PSKIdentity value.
### fn Tls13BuildPSKExtension(identities:list:Tls13PSKIdentity, binders:list:list:byte) list:byte, error
Tls13BuildPSKExtension encodes the identities and binders extension.  The
extension is required to be last in ClientHello; this helper leaves that
ordering decision to the caller.
### fn Tls13ParsePSKExtension(extension:list:byte) Tls13ParsedPSK, error
Tls13ParsePSKExtension decodes a TLS 1.3 pre_shared_key extension payload.
### fn NewTlsClientConfig(store:crypto.TrustStore) TlsClientConfig
NewTlsClientConfig constructs a TLS client configuration using store.
### fn TlsDialWithStore(host:string, port:int64, timeout:int64, store:crypto.TrustStore) SecureConn, error
TlsDialWithStore connects to host:port over TLS using an explicit trust
store, verifying the server certificate and hostname before returning.
### fn TlsClientWithALPN(conn:net.Conn, host:string, protocols:list:string, store:crypto.TrustStore) SecureConn, error
TlsClientWithALPN negotiates TLS 1.3 or TLS 1.2 over an established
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
Tls13ALPNExtension encodes a TLS ALPN extension payload for protocols.
### fn Tls13ParseALPN(extension:list:byte) list:string, error
Tls13ParseALPN decodes a TLS ALPN extension payload into protocol names.
### fn Tls13HasDowngradeSentinel(random:list:byte) bool
Tls13HasDowngradeSentinel reports whether random carries an RFC 8446 §4.1.3
downgrade protection sentinel.
### fn Tls13RejectDowngrade(random:list:byte, negotiatedVersion:int64, offeredTLS13:bool) error
Tls13RejectDowngrade checks random for TLS 1.3 downgrade sentinels when a
lower version was negotiated.
### fn Tls13ValidateEarlyDataExtension(body:list:byte) error
Tls13ValidateEarlyDataExtension validates the empty TLS 1.3 early_data
extension used in ClientHello and EncryptedExtensions.
### fn Tls13ValidateKeyShare(group:int64, key:list:byte) error
Tls13ValidateKeyShare validates the encoded key length for a TLS 1.3 group.
Experimental post-quantum groups are accepted only when their exact wire
representation is present; unknown groups are rejected by this release.
### fn Tls13ValidateServerKeyShare(group:int64, key:list:byte) error
Tls13ValidateServerKeyShare checks that key has a valid length for group.
### fn Tls13BuildClientHello(host:string, protocols:list:string, share:Tls13KeyShare) list:byte, error
Tls13BuildClientHello creates a fresh, non-resumed TLS 1.3 ClientHello.
### fn Tls13StartHandshake(host:string, protocols:list:string) Tls13HandshakeState, error
Tls13StartHandshake creates a new client handshake state and ClientHello for host.
### fn Tls13AcceptServerHello(state:Tls13HandshakeState, body:list:byte) error
Tls13AcceptServerHello parses body and derives the handshake secret in state.
### fn Tls13ParseServerHello(body:list:byte) Tls13ServerHello, error
Tls13ParseServerHello decodes a raw TLS 1.3 ServerHello handshake body.
### fn Tls13GenerateKeyShare() Tls13KeyShare, error
Tls13GenerateKeyShare generates a fresh ephemeral X25519 key share.
### fn Tls13SharedSecret(share:Tls13KeyShare, peerPublicKey:list:byte) list:byte, error
Tls13SharedSecret computes the X25519 shared secret with peerPublicKey.
### fn Tls13ValidateCertificateRequest(body:list:byte) error
Tls13ValidateCertificateRequest validates a TLS 1.3 CertificateRequest
body, including its context and extension lengths.
### fn Tls13SignCertificateVerify(credentials:TlsCredentials, transcriptHash:list:byte) list:byte, error
Tls13SignCertificateVerify signs the transcript using the server
CertificateVerify context.
### fn Tls13VerifyCertificateVerify(certificate:crypto.X509Certificate, transcriptHash:list:byte, signature:list:byte, server:bool) bool
Tls13VerifyCertificateVerify verifies a TLS 1.3 CertificateVerify signature.
### fn Tls13ExpandLabel(secret:list:byte, label:string, context:list:byte, length:int64) list:byte, error
Tls13ExpandLabel computes HKDF-Expand-Label (RFC 8446 §7.1) using SHA-256.
### fn Tls13DeriveSecret(secret:list:byte, label:string, transcriptHash:list:byte) list:byte, error
Tls13DeriveSecret computes Derive-Secret (RFC 8446 §7.1) using SHA-256.
### fn Tls13EmptyHash() list:byte
Tls13EmptyHash returns the SHA-256 digest of the empty byte sequence.
### fn Tls13EarlySecret(ikm:list:byte) list:byte
Tls13EarlySecret computes the TLS 1.3 Early Secret from ikm.
### fn Tls13HandshakeSecret(earlySecret:list:byte, sharedSecret:list:byte) list:byte, error
Tls13HandshakeSecret derives the TLS 1.3 Handshake Secret from earlySecret and sharedSecret.
### fn Tls13MasterSecret(handshakeSecret:list:byte) list:byte, error
Tls13MasterSecret derives the TLS 1.3 Master Secret from handshakeSecret.
### fn Tls13FrameInner(content:list:byte, contentType:int64, padding:int64) list:byte, error
Tls13FrameInner adds the TLS 1.3 content-type octet and optional zero
padding to plaintext before AEAD sealing.
### fn Tls13UnframeInner(data:list:byte) list:byte, uint8, error
Tls13UnframeInner removes zero padding and returns content plus its
authenticated content type. Empty content and missing type octets fail.
### fn Tls13Nonce(iv:list:byte, sequence:int64) list:byte, error
Tls13Nonce XORs the per-record sequence number into a static AEAD IV.
### fn Tls13Seal(cipher:int64, key:list:byte, iv:list:byte, sequence:int64, contentType:int64, plaintext:list:byte) list:byte, error
Tls13Seal encrypts and authenticates a TLS 1.3 inner plaintext record.
### fn Tls13Open(cipher:int64, key:list:byte, iv:list:byte, sequence:int64, sealed:list:byte) list:byte, uint8, error
Tls13Open decrypts and verifies a TLS 1.3 ciphertext record, returning (plaintext, contentType, error).
## Methods

### Leaf(TlsCredentials) crypto.X509Certificate
Leaf returns the leaf X.509 certificate of this credential bundle.
### CertificateChain(TlsCredentials) list:crypto.X509Certificate
CertificateChain returns the full leaf-to-intermediate X.509 certificate chain.
### PrivateKey(TlsCredentials) crypto.RSAPrivateKey
PrivateKey returns the RSA private key, or nil if another key type is used.
### ECDSAPrivateKey(TlsCredentials) crypto.ECDSAPrivateKey
ECDSAPrivateKey returns the P-256 ECDSA private key, or nil.
### UsesECDSA(TlsCredentials) bool
UsesECDSA reports whether this credential signs with ECDSA P-256.
### Ed25519PrivateKey(TlsCredentials) crypto.Ed25519PrivateKey
Ed25519PrivateKey returns the Ed25519 private key, or nil.
### UsesEd25519(TlsCredentials) bool
UsesEd25519 reports whether this credential signs with Ed25519.
### MLDSA65PrivateKey(TlsCredentials) crypto.MLDSA65PrivateKey
MLDSA65PrivateKey returns the ML-DSA-65 private key, or nil.
### UsesMLDSA65(TlsCredentials) bool
UsesMLDSA65 reports whether this credential signs with ML-DSA-65.
### MLDSA44PrivateKey(TlsCredentials) crypto.MLDSA44PrivateKey
MLDSA44PrivateKey returns the ML-DSA-44 private key, or nil.
### UsesMLDSA44(TlsCredentials) bool
UsesMLDSA44 reports whether this credential signs with ML-DSA-44.
### MLDSA87PrivateKey(TlsCredentials) crypto.MLDSA87PrivateKey
MLDSA87PrivateKey returns the ML-DSA-87 private key, or nil.
### UsesMLDSA87(TlsCredentials) bool
UsesMLDSA87 reports whether this credential signs with ML-DSA-87.
### Group(Tls13PQKeyShare) int64
Group returns the TLS named group identifier for this key share.
### PublicKey(Tls13PQKeyShare) list:byte
PublicKey returns the concatenated hybrid public key share bytes.
### ServerKeyShare(Tls13PQEncapsulation) list:byte
ServerKeyShare returns the hybrid server key share bytes to send in ServerHello.
### SharedSecret(Tls13PQEncapsulation) list:byte
SharedSecret returns the combined X25519 + ML-KEM shared secret bytes.
### ALPN(TlsServerConfig, protocols:list:string)
ALPN configures the server's preference-independent protocol set.
### Protocols(TlsServerConfig) list:string
Protocols returns the server's configured ALPN protocol list.
### KeyExchangeGroups(TlsServerConfig, groups:list:int64)
KeyExchangeGroups enables experimental post-quantum TLS 1.3 groups.
An empty list preserves the historical X25519-only behaviour.
### KeyExchangeGroupsValue(TlsServerConfig) list:int64
KeyExchangeGroupsValue returns the server's configured key-exchange groups.
### HandshakeTimeout(TlsServerConfig, seconds:int64)
HandshakeTimeout sets the total handshake limit in seconds (default 30).
Zero explicitly disables the handshake deadline.
### SessionTickets(TlsServerConfig, store:TlsSessionTicketBackend)
SessionTickets records an explicit process-local store for the future live
resumption path. A nil store keeps resumption disabled.
### SessionTicketStore(TlsServerConfig) TlsSessionTicketBackend
SessionTicketStore returns the configured TLS 1.3 session ticket store.
### RequestClientCertificate(TlsServerConfig)
RequestClientCertificate asks for a client certificate but permits an
empty Certificate message.
### RequireClientCertificate(TlsServerConfig)
RequireClientCertificate makes absence of a certificate a handshake error.
### ClientAuthentication(TlsServerConfig) int64
ClientAuthentication returns the configured TlsClientAuth* policy constant.
### ClientTrustStore(TlsServerConfig, store:crypto.TrustStore)
ClientTrustStore sets the roots used to validate client certificates.
### ClientTrustStoreValue(TlsServerConfig) crypto.TrustStore
ClientTrustStoreValue returns the CA trust store used to verify client certs.
### EnablePostHandshakeAuthentication(TlsServerConfig)
EnablePostHandshakeAuthentication requests client authentication after
the initial handshake has completed.
### EnableEarlyData(TlsServerConfig, policy:TlsReplayPolicy) error
EnableEarlyData opts the server into TLS 1.3 early-data processing.
### ReplayPolicy(TlsServerConfig) TlsReplayPolicy
ReplayPolicy returns the server's 0-RTT early-data replay policy.
### Accept(TlsListener) SecureConn, error
Accept accepts the next TCP client and completes the TLS 1.3 handshake.
### Close(TlsListener) error
Close closes the underlying TCP listener.
### Open(TlsListener) bool
Open reports whether the listener is still open.
### SetTimeout(TlsListener, seconds:int64) error
SetTimeout sets the accept and handshake timeout in seconds.
### Ticket(TlsSessionTicket) list:byte
Ticket returns the opaque session ticket bytes.
### PSK(TlsSessionTicket) list:byte
PSK returns the resumption pre-shared key bytes.
### Cipher(TlsSessionTicket) int64
Cipher returns the TLS 1.3 cipher suite identifier for this ticket.
### Hash(TlsSessionTicket) int64
Hash returns the transcript hash algorithm identifier for this ticket.
### Expires(TlsSessionTicket) int64
Expires returns the Unix timestamp when this ticket expires.
### EarlyDataLimit(TlsSessionTicket) int64
EarlyDataLimit returns the maximum 0-RTT early data size allowed.
### SetEarlyDataLimit(TlsSessionTicket, limit:int64)
SetEarlyDataLimit sets the maximum 0-RTT early data size in bytes.
### Enabled(TlsSessionTicketBackend) bool
Enabled reports whether session ticket issuance is active.
### Lifetime(TlsSessionTicketBackend) int64
Lifetime returns the ticket validity window in seconds.
### Issue(TlsSessionTicketBackend, psk:list:byte, cipher:int64, hash:int64) TlsSessionTicket, error
Issue mints an encrypted session ticket for psk, cipher, and hash.
### Accept(TlsSessionTicketBackend, ticket:list:byte, cipher:int64, hash:int64) TlsSessionTicket, error
Accept decrypts and validates ticket for cipher and hash.
### Consume(TlsSessionTicketBackend, ticket:list:byte, cipher:int64, hash:int64) error
Consume marks ticket as used to prevent single-use replay.
### Enabled(TlsSessionTicketStore) bool
Enabled reports whether session ticket issuance is active.
### Lifetime(TlsSessionTicketStore) int64
Lifetime returns the ticket validity window in seconds.
### Initialise(TlsSessionTicketStore) error
Initialise generates the ticket encryption key if not already set.
### Issue(TlsSessionTicketStore, psk:list:byte, cipher:int64, hash:int64) TlsSessionTicket, error
Issue mints an encrypted session ticket for psk, cipher, and hash.
### Accept(TlsSessionTicketStore, ticket:list:byte, cipher:int64, hash:int64) TlsSessionTicket, error
Accept decrypts and validates ticket for cipher and hash.
### Consume(TlsSessionTicketStore, ticket:list:byte, cipher:int64, hash:int64) error
Consume marks ticket as used to prevent single-use replay.
### Put(TlsClientSessionCache, host:string, session:TlsSessionTicket) error
Put stores a resumption session ticket for host.
### Take(TlsClientSessionCache, host:string) TlsSessionTicket
Take retrieves a cached unexpired session ticket for host, or nil.
### Remove(TlsClientSessionCache, host:string)
Remove deletes any cached session ticket for host.
### Put(TlsClientSessionBackend, host:string, session:TlsSessionTicket) error
Put stores a resumption session ticket for host.
### Take(TlsClientSessionBackend, host:string) TlsSessionTicket
Take retrieves a cached unexpired session ticket for host, or nil.
### Remove(TlsClientSessionBackend, host:string)
Remove deletes any cached session ticket for host.
### AllowEarlyData(TlsReplayPolicy, identity:list:byte, clientAddress:string, age:int64) bool
AllowEarlyData reports whether early application data is permitted.
### Identity(Tls13PSKIdentity) list:byte
Identity returns the raw PSK identity bytes.
### ObfuscatedAge(Tls13PSKIdentity) int64
ObfuscatedAge returns the ticket's obfuscated age in milliseconds.
### Identities(Tls13ParsedPSK) list:Tls13PSKIdentity
Identities returns the parsed PSK identity entries.
### Binders(Tls13ParsedPSK) list:list:byte
Binders returns the parsed PSK binder HMAC values.
### ClientCredentials(TlsClientConfig, credentials:TlsCredentials)
ClientCredentials configures mutual-TLS client certificate credentials.
### SessionCache(TlsClientConfig, cache:TlsClientSessionBackend)
SessionCache attaches a TLS 1.3 client session ticket cache.
### TrustStore(TlsClientConfig) crypto.TrustStore
TrustStore returns the configured CA trust store.
### Credentials(TlsClientConfig) TlsCredentials
Credentials returns the configured client credentials, or nil.
### SessionCacheValue(TlsClientConfig) TlsClientSessionBackend
SessionCacheValue returns the configured client session cache, or nil.
### ALPN(TlsClientConfig, protocols:list:string)
ALPN configures the ordered list of offered ALPN protocol names.
### Protocols(TlsClientConfig) list:string
Protocols returns the configured ALPN protocol list.
### KeyExchangeGroups(TlsClientConfig, groups:list:int64)
KeyExchangeGroups enables experimental post-quantum TLS 1.3 groups.
An empty list uses the default client groups and permits TLS 1.2.
### KeyExchangeGroupsValue(TlsClientConfig) list:int64
KeyExchangeGroupsValue returns the configured TLS 1.3 key-exchange groups.
### EnableEarlyData(TlsClientConfig, source:fn:>list:byte;error) error
EnableEarlyData supplies one-shot application bytes for TLS 1.3 0-RTT.
### EarlyDataSource(TlsClientConfig) fn:>list:byte;error
EarlyDataSource returns the configured 0-RTT early-data callback, or nil.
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
LocalAddr returns the local host address and port of the underlying socket.
### PeerAddr(SecureConn) string, int64, error
PeerAddr returns the remote host address and port of the underlying socket.
### Random(Tls13ServerHello) list:byte
Random returns the 32-byte server random value.
### Cipher(Tls13ServerHello) int64
Cipher returns the selected TLS 1.3 cipher suite identifier.
### PeerKey(Tls13ServerHello) list:byte
PeerKey returns the server's key-share public key bytes.
### KeyGroup(Tls13ServerHello) int64
KeyGroup returns the negotiated key-exchange named group identifier.
### SelectedPSK(Tls13ServerHello) int64
SelectedPSK returns the selected PSK identity index, or -1 if none.
### ClientHello(Tls13HandshakeState) list:byte
ClientHello returns the encoded ClientHello handshake message.
### ServerHello(Tls13HandshakeState) Tls13ServerHello
ServerHello returns the parsed ServerHello message.
### HandshakeSecret(Tls13HandshakeState) list:byte
HandshakeSecret returns the derived TLS 1.3 handshake secret.
### TranscriptHash(Tls13HandshakeState) list:byte
TranscriptHash returns the current SHA-256/SHA-384 handshake transcript hash.
### PrivateKey(Tls13KeyShare) list:byte
PrivateKey returns the ephemeral 32-byte X25519 private key.
### PublicKey(Tls13KeyShare) list:byte
PublicKey returns the ephemeral 32-byte X25519 public key.
## Constants

### const TLS13GroupMLKEM1024:int64
MLKEM1024 uses the assigned TLS Supported Group identifier. The hybrid
implementation is not one of the currently assigned X25519/ML-KEM groups,
so it remains private-use until its exact standardised construction lands.
### const TLS13GroupX25519MLKEM1024:int64
TLS 1.3 post-quantum hybrid key-exchange named group identifiers.
### const TLS13GroupX25519MLKEM768:int64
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
### const RootBundle:string
Bundled root certificates (PEM), the default trust store.
### const TlsClientAuthNone:int64
Client certificate authentication policy constants for TLS servers.
### const TlsClientAuthRequest:int64
### const TlsClientAuthRequire:int64
### const TLS13CipherAES128GCM:int64
TLS 1.3 cipher suite identifiers and protocol version constants (RFC 8446).
### const TLS13CipherAES256GCM:int64
### const TLS13CipherChaCha20Poly1305:int64
### const TLS13MaxEarlyData:int64
### const TLS13Version:int64
### const TLS12Version:int64
## Types

### TlsCredentials
TlsCredentials contains a validated RSA certificate chain and its matching
private key. PEM and filesystem loading deliberately remain outside this
protocol-facing object.
### HandshakeState
HandshakeState carries everything the client handshake needs across its
records and messages.
### Tls13LiveState
Tls13LiveState holds handshake transcript, keys, and negotiation state for a
live TLS 1.3 connection.
### Tls13PQKeyShare
Tls13PQKeyShare holds a client's hybrid X25519 + ML-KEM key-share keypair.
### Tls13PQEncapsulation
Tls13PQEncapsulation pairs a server's hybrid key share with the derived secret.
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
TlsServerState tracks per-connection server handshake state.
### TlsListener
TlsListener accepts and completes TLS handshakes before returning secure
connections to the caller.
### TlsSessionTicket
TlsSessionTicket holds a TLS 1.3 resumption ticket, PSK, and metadata.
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
TlsClientSessionCache stores resumable TLS 1.3 client tickets keyed by host.
### TlsClientSessionBackend
TlsClientSessionBackend permits a caller to share client sessions across
processes or machines. Take must return nil for expired or invalid entries.
### TlsReplayPolicy
TlsReplayPolicy decides whether a PSK identity may send TLS 1.3 early data.
Implementations must provide their own durable replay tracking.
### Tls13PSKIdentity
Tls13PSKIdentity represents one pre-shared key identity and obfuscated age.
### Tls13ParsedPSK
Tls13ParsedPSK holds the decoded identities and binders of a PSK extension.
### TlsClientConfig
TlsClientConfig contains opt-in state for features that are not part of
the historical dial signatures. The existing TlsDial* functions continue
to use a fresh handshake and keep these options disabled.
### SecureConn
SecureConn is a verified TLS connection. It owns the TCP socket, the record
buffer and the record cipher, and pages decrypted application data to its
caller in read() calls.
### Tls13ServerHello
Tls13ServerHello holds parsed fields from a TLS 1.3 ServerHello message.
### Tls13HandshakeState
Tls13HandshakeState tracks client-side TLS 1.3 handshake messages and secrets.
### Tls13KeyShare
Tls13KeyShare holds an ephemeral X25519 key-share keypair.
