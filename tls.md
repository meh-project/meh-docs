# TLS and HTTPS

Extended suites require the separate `meh-tests` checkout. Set
`MEH_TEST_ROOT` to its path (default: the compiler's sibling `../meh-tests`)
and export `MEH_COMPILER_ROOT` when the compiler is elsewhere. For commands
below, use `export MEH_TEST_ROOT="${MEH_TEST_ROOT:-$PWD/../meh-tests}"`
from the compiler root.

The `tls` module provides verified TLS connections for HTTPS clients and TLS
listeners for servers. A connection verifies the peer certificate's validity,
server-authentication usage, hostname and chain before returning it to the
caller.

## Client connections

Use `TlsDial(host, port)` or `TlsDialTimeout(host, port, timeout)` with the
bundled root store. Use `TlsDialWithStore` when the application needs an
explicit `crypto.TrustStore`, such as a private CA or a test certificate.

`TlsClientWithALPN` applies the same default when its `store` argument is nil,
including when wrapping an established proxy connection. It owns the supplied
connection and closes it if trust-store initialisation or the handshake fails.
Pass `crypto.NewTrustStore()` when an intentionally empty trust store is
required.

```text
store = crypto.NewTrustStore()
store.AddPEM(privateRoot)
connection, e = tls.TlsDialWithStore("service.example", 443, 5, store)
```

Ordinary dial functions negotiate TLS 1.3 or TLS 1.2 on the same connection,
including ALPN. A handshake error never triggers a lower-version reconnection.
Client credentials, early data and explicitly configured key-exchange groups
require TLS 1.3. Downgrade sentinels are checked before accepting TLS 1.2.

## ALPN

Offer protocols with `TlsDialWithALPN`. The returned `SecureConn` reports the
negotiated value through `SelectedProtocol()`. An empty value means that no
protocol was selected; a server must not select a protocol the client did not
offer.

Configure a TLS server with `TlsServerConfig.ALPN` before passing it to
`ListenTLS`:

```text
config = new tls.TlsServerConfig(credentials)
config.ALPN(["h2", "http/1.1"])
listener, e = tls.ListenTLS("127.0.0.1", 443, 16, config)
```

Server handshakes default to a 30-second absolute deadline, including trickling
peers. `config.HandshakeTimeout(0)` explicitly disables it. Successful accepts
clear the handshake deadline. Requesting, requiring or configuring post-handshake
client authentication rejects TLS 1.2; these policies require TLS 1.3.

For STARTTLS-style protocols, `tls.TlsServer(conn, config)` upgrades an
established connection. It takes ownership of `conn` and closes it on failure.
Finish plaintext framing before calling it, without reading following TLS bytes
into a plaintext buffer. The configured handshake timeout applies; success
clears that deadline, so set application deadlines afterwards.

`http.ServeTLS(listener, handler)` dispatches `h2` connections to the HTTP/2
transport and keeps HTTP/1.1 as the fallback when that is the negotiated
protocol. HTTPS clients likewise offer `h2` and `http/1.1` through the normal
HTTP request helpers.

Custom request headers use `Request.SetHeader` and are sent by `http.Do` or
`http.RequestWithStore` for both HTTP/1.1 and HTTP/2.

The initial HTTP/2 transport is intentionally conservative: it processes one
request stream at a time and supports the HPACK static table plus literal
headers, with Huffman decoding but no dynamic table. It does not provide h2c or
HTTP/2 early data. Both endpoints credit received DATA with connection-level
`WINDOW_UPDATE` frames and advertise a large stream receive window, so bodies
are not limited to the initial 64 KiB flow-control window.

## Protocol coverage

The live TLS 1.3 path currently supports:

- X25519 key shares;
- TLS_AES_128_GCM_SHA256, TLS_AES_256_GCM_SHA384 and
  TLS_CHACHA20_POLY1305_SHA256;
- RSA-PSS-SHA256 and ECDSA P-256 server certificate authentication;
- Ed25519 server certificate-chain and CertificateVerify verification;
- ML-DSA-44, ML-DSA-65 and ML-DSA-87 X.509 parsing and peer verification;
- certificate-chain, hostname and trust-store verification;
- encrypted handshake and application records with independent keys and
  sequence counters; and
- close-notify alerts and negotiated TLS 1.2 compatibility.

Local ML-DSA TLS signing credentials are rejected pending constant-time review.
RSA signing requires complete, consistent PKCS#1 or PKCS#8 prime/CRT material;
n/e/d-only keys cannot sign. Signing uses fresh message and exponent blinding,
even for caller-salted PSS, and checks the result before returning it. P-256 and
Ed25519 use separate fixed-width private arithmetic. See
[security remediation](security.md) for verification scope and limits.

Session resumption is opt-in. Create a `TlsClientConfig`, attach a
`TlsClientSessionCache`, and use `TlsDialWithConfig`; configure the server with
an initialised `NewTlsSessionTicketStore`:

```text
cache = tls.NewTlsClientSessionCache()
config = tls.NewTlsClientConfig(store)
config.SessionCache(cache)
connection, e = tls.TlsDialWithConfig("service.example", 443, 5, config)
```

Tickets and cached PSKs are process-local and held in memory only.
`NewTlsSessionTicketStore` is disabled until `Initialise` succeeds; tickets are
AES-256-GCM authenticated, expire, bind the TLS cipher and hash, and are
single-use. Resumption does not enable early application data unless explicitly
configured.

Client-authentication policy can be selected on `TlsServerConfig` with
`RequestClientCertificate` or `RequireClientCertificate`, and roots can be
provided with `ClientTrustStore`. Clients attach matching credentials with
`TlsClientConfig.ClientCredentials`. The server validates certificate chains,
client-authentication purpose and `CertificateVerify` before completing the
handshake. Post-handshake requests can be enabled with
`EnablePostHandshakeAuthentication`; clients process requests when
`SecureConn.read` encounters them, including an empty refusal when no
credentials are configured.

0-RTT is opt-in and remains disabled by default. A client supplies an
`EnableEarlyData` callback returning the bytes for the current request; the
server supplies a `TlsReplayPolicy` deciding whether the ticket, peer address
and obfuscated age may be accepted. Early data is capped at
`TLS13MaxEarlyData` (16 KiB), is buffered for ordinary `SecureConn.read`, and
is never automatically replayed. `SecureConn.EarlyDataAccepted` reports the
server decision. The API deliberately has no early-data support without a
caller-supplied replay policy.

Post-quantum key shares are opt-in through `TlsClientConfig.KeyExchangeGroups`
and `TlsServerConfig.KeyExchangeGroups`. The live TLS 1.3 path supports the
assigned standalone MLKEM1024 group, standard X25519MLKEM768 (`0x11EC`), and a
private-use X25519+ML-KEM-1024 hybrid group; empty configuration retains
X25519. The private-use hybrid is not an OpenSSL interoperability profile.
OpenSSL interoperability tests run when the installed OpenSSL exposes the
required ML-KEM groups and otherwise report a capability-gated skip.

## Diagnostics and tests

Set `MEH_TLS_DEBUG=1` to emit handshake and record fingerprints to standard
error. Diagnostics do not print plaintext, certificates, private keys,
traffic secrets or complete ciphertexts.

Isolated TLS regressions remain in `tests/toolchain`. Peer and network checks live in `meh-tests`:

```sh
tests/toolchain/tls13_schedule.meh
"$MEH_TEST_ROOT/toolchain/tls_aes256_test.sh"
"$MEH_TEST_ROOT/toolchain/tls_ecdsa_client_test.sh"
"$MEH_TEST_ROOT/toolchain/tls_ed25519_client_test.sh"
"$MEH_TEST_ROOT/toolchain/tls_certificate_verification_test.sh"
"$MEH_TEST_ROOT/toolchain/tls_alpn_test.sh"
"$MEH_TEST_ROOT/toolchain/tls_http_proxy_demo_test.sh"
"$MEH_TEST_ROOT/toolchain/http_connect_proxy_test.sh"
tests/toolchain/tls_pem_parse_test.sh
"$MEH_TEST_ROOT/toolchain/tls_timing_test.sh"
"$MEH_TEST_ROOT/toolchain/tls_public_hosts_test.sh"
```

`tls_timing_test.sh` and `tls_public_hosts_test.sh` use public endpoints and
skip when the network is unavailable; `tls_pem_parse_test.sh` skips when no
platform CA bundle is installed.
