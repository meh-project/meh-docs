# crypto

## Functions

### fn AESBlockEncrypt(key:list:byte, block:list:byte) list:byte
AESBlockEncrypt encrypts one 16-byte block. Invalid inputs or missing CPU
AES/polynomial-multiply support return an empty slice.
### fn AESGCMSeal(key:list:byte, nonce:list:byte, aad:list:byte, plaintext:list:byte) list:byte
AESGCMSeal encrypts plaintext using a 16-, 24- or 32-byte key and returns
ciphertext followed by a 16-byte tag. An invalid key, empty nonce or missing
CPU AES/polynomial-multiply support returns an empty slice.
### fn AESGCMOpen(key:list:byte, nonce:list:byte, aad:list:byte, sealed:list:byte) list:byte, error
AESGCMOpen authenticates and decrypts a sealed value. Invalid inputs,
authentication failure or missing CPU AES/polynomial-multiply support
return an error and no plaintext.
### fn AES128GCMSeal(key:list:byte, nonce:list:byte, aad:list:byte, plaintext:list:byte) list:byte
AES128GCMSeal is AESGCMSeal with a 128-bit key; an invalid key length
returns an empty slice.
### fn AES192GCMSeal(key:list:byte, nonce:list:byte, aad:list:byte, plaintext:list:byte) list:byte
AES192GCMSeal is AESGCMSeal with a 192-bit key; an invalid key length
returns an empty slice.
### fn AES256GCMSeal(key:list:byte, nonce:list:byte, aad:list:byte, plaintext:list:byte) list:byte
AES256GCMSeal is AESGCMSeal with a 256-bit key; an invalid key length
returns an empty slice.
### fn ParseDER(data:list:byte) DerValue, error
ParseDER parses a single, strict DER value from data and rejects trailing
bytes, BER indefinite lengths and non-canonical encodings.
### fn Base64Encode(data:list:byte) string
Base64Encode encodes data using the standard base64 alphabet with padding.
### fn Base64Decode(text:string) list:byte, error
Base64Decode decodes standard base64 text, returning an error on invalid
length or characters.
### fn GenerateCertificate(subject:string, algorithm:int64, kind:int64) GeneratedCertificate, error
GenerateCertificate creates an in-memory certificate and matching PKCS#8
key. RSA and ECDSA produce self-signed certificates; Ed25519 also supports
the local-CA mode.
### fn GenerateCertificateFiles(base:string, subject:string, algorithm:int64, kind:int64) error
GenerateCertificateFiles creates a certificate and writes PEM files using
base.crt and base.key. Private-key permissions are restricted to the owner.
### fn ChaCha20(key:list:byte, nonce:list:byte, counter:uint64, data:list:byte) list:byte
ChaCha20 applies the ChaCha20 stream cipher to data with a 32-byte key and
12-byte nonce, returning the keystream-mixed result.
### fn ChaCha20Poly1305Seal(key:list:byte, nonce:list:byte, aad:list:byte, plaintext:list:byte) list:byte
ChaCha20Poly1305Seal encrypts plaintext with ChaCha20-Poly1305, returning
ciphertext concatenated with the 16-byte tag.
### fn ChaCha20Poly1305Open(key:list:byte, nonce:list:byte, aad:list:byte, sealed:list:byte) list:byte, error
ChaCha20Poly1305Open authenticates and decrypts a value sealed by
ChaCha20Poly1305Seal, returning an error when the tag does not match.
### fn NewECDSAPublicKey(encoded:list:byte) ECDSAPublicKey, error
NewECDSAPublicKey parses an uncompressed P-256 point.
### fn NewECDSAPrivateKeyPKCS8DER(data:list:byte) ECDSAPrivateKey, error
NewECDSAPrivateKeyPKCS8DER parses a PKCS#8 P-256 private key.
### fn ECDSASignSHA256(key:ECDSAPrivateKey, digest:list:byte) list:byte, error
ECDSASignSHA256 signs a SHA-256 digest using a fresh random P-256 nonce.
### fn ECDSAVerifySHA256(key:ECDSAPublicKey, digest:list:byte, signature:list:byte) bool
ECDSAVerifySHA256 verifies an ECDSA P-256 signature over a SHA-256 digest.
### fn ECDSAVerifySHA384(key:ECDSAPublicKey, digest:list:byte, signature:list:byte) bool
ECDSAVerifySHA384 verifies an ECDSA P-256 signature over a SHA-384 digest.
### fn ECDSAVerifySHA512(key:ECDSAPublicKey, digest:list:byte, signature:list:byte) bool
ECDSAVerifySHA512 verifies an ECDSA P-256 signature over a SHA-512 digest.
### fn NewEd25519PublicKey(encoded:list:byte) Ed25519PublicKey, error
NewEd25519PublicKey parses a canonical compressed Ed25519 public key.
### fn NewEd25519PrivateKeyPKCS8DER(data:list:byte) Ed25519PrivateKey, error
NewEd25519PrivateKeyPKCS8DER parses a PKCS#8 Ed25519 private key.
### fn Ed25519Verify(key:Ed25519PublicKey, message:list:byte, signature:list:byte) bool
Ed25519Verify verifies an Ed25519 signature over message.
### fn Ed25519Sign(key:Ed25519PrivateKey, message:list:byte) list:byte, error
Ed25519Sign signs message using the deterministic Ed25519 construction.
### fn Field25519FromLittle(data:list:byte) Field25519Element
Field25519FromLittle decodes a 32-byte little-endian integer into a field element.
### fn Field25519ToLittle(value:Field25519Element) list:byte
Field25519ToLittle encodes value canonically as 32 little-endian bytes.
### fn Field25519Zero() Field25519Element
Field25519Zero returns the additive identity element 0.
### fn Field25519One() Field25519Element
Field25519One returns the multiplicative identity element 1.
### fn Field25519Copy(value:Field25519Element) Field25519Element
Field25519Copy returns a deep copy of value.
### fn Field25519Add(a:Field25519Element, b:Field25519Element) Field25519Element
Field25519Add returns a + b mod (2^255 - 19).
### fn Field25519Sub(a:Field25519Element, b:Field25519Element) Field25519Element
Field25519Sub returns a - b mod (2^255 - 19).
### fn Field25519Mul(a:Field25519Element, b:Field25519Element) Field25519Element
Field25519Mul returns a * b mod (2^255 - 19).
### fn Field25519Square(a:Field25519Element) Field25519Element
Field25519Square returns a^2 mod (2^255 - 19).
### fn Field25519CSwap(a:Field25519Element, b:Field25519Element, swap:int64)
Field25519CSwap conditionally swaps a and b in constant time when swap != 0.
### fn Field25519Inverse(a:Field25519Element) Field25519Element
Field25519Inverse returns the multiplicative inverse a^(-1) mod (2^255 - 19).
### fn Field25519ElementFromUint(value:uint64) Field25519Element
Field25519ElementFromUint constructs a field element from a 64-bit integer.
### fn HKDFExtract(salt:list:byte, ikm:list:byte) list:byte
HKDF-SHA256 and HKDF-SHA384, RFC 5869. Expand rejects output lengths beyond
the protocol limit instead of silently wrapping the one-byte block counter.
### fn HKDFExpand(prk:list:byte, info:list:byte, length:int64) list:byte, error
HKDFExpand expands a pseudorandom key into length bytes of output, or an
error when the request exceeds 8160 bytes.
### fn HKDF(salt:list:byte, ikm:list:byte, info:list:byte, length:int64) list:byte, error
HKDF extracts a pseudorandom key from salt and ikm, then expands it to
length bytes.
### fn HKDFExtractSHA384(salt:list:byte, ikm:list:byte) list:byte
HKDFExtractSHA384 extracts a SHA-384 pseudorandom key from salt and IKM.
### fn HKDFExpandSHA384(prk:list:byte, info:list:byte, length:int64) list:byte, error
HKDFExpandSHA384 expands a SHA-384 pseudorandom key, or returns an error
when the request exceeds the 255-block HKDF limit.
### fn HKDFSHA384(salt:list:byte, ikm:list:byte, info:list:byte, length:int64) list:byte, error
HKDFSHA384 extracts and expands a SHA-384 pseudorandom key.
### fn HMACSHA224(key:list:byte, data:list:byte) list:byte
HMACSHA224 returns the HMAC-SHA-224 of data under key.
### fn HMACSHA256(key:list:byte, data:list:byte) list:byte
HMACSHA256 returns the HMAC-SHA-256 of data under key.
### fn HMACSHA384(key:list:byte, data:list:byte) list:byte
HMACSHA384 returns the HMAC-SHA-384 of data under key.
### fn HMACSHA512(key:list:byte, data:list:byte) list:byte
HMACSHA512 returns the HMAC-SHA-512 of data under key.
### fn ConstantTimeEqual(a:list:byte, b:list:byte) bool
ConstantTimeEqual compares equal-length byte strings without returning on
the first mismatch.  Length is public protocol metadata and is checked
separately.
### fn HMACSHA224Verify(key:list:byte, data:list:byte, tag:list:byte) bool
HMACSHA224Verify verifies tags from half through the full digest length.
### fn HMACSHA256Verify(key:list:byte, data:list:byte, tag:list:byte) bool
HMACSHA256Verify verifies tags from half through the full digest length.
### fn HMACSHA384Verify(key:list:byte, data:list:byte, tag:list:byte) bool
HMACSHA384Verify verifies tags from half through the full digest length.
### fn HMACSHA512Verify(key:list:byte, data:list:byte, tag:list:byte) bool
HMACSHA512Verify verifies tags from half through the full digest length.
### fn MLDSA65SignInternal(key:MLDSA65PrivateKey, mu:list:byte, randomness:list:byte) list:byte, error
MLDSA65SignInternal signs a caller-supplied 64-byte representative.
### fn MLDSA65SignWithContext(key:MLDSA65PrivateKey, message:list:byte, context:list:byte, randomness:list:byte) list:byte, error
MLDSA65SignWithContext signs message with a context of at most 255 bytes.
### fn MLDSA65Sign(key:MLDSA65PrivateKey, message:list:byte, randomness:list:byte) list:byte, error
MLDSA65Sign signs message with an empty context. Randomness must contain 32 bytes.
### fn MLDSA65VerifyInternal(key:MLDSA65PublicKey, mu:list:byte, signature:list:byte) bool
MLDSA65VerifyInternal verifies a signature over a 64-byte representative.
### fn MLDSA65VerifyWithContext(key:MLDSA65PublicKey, message:list:byte, context:list:byte, signature:list:byte) bool
MLDSA65VerifyWithContext verifies message with a context of at most 255 bytes.
### fn MLDSA65Verify(key:MLDSA65PublicKey, message:list:byte, signature:list:byte) bool
MLDSA65Verify verifies a signature over message with an empty context.
### fn MLDSA65KeyGen(seed:list:byte) MLDSA65KeyPair, error
MLDSA65KeyGen derives an ML-DSA-65 key pair from a 32-byte seed.
### fn MLDSA65PublicKeyFromBytes(data:list:byte) MLDSA65PublicKey, error
MLDSA65PublicKeyFromBytes parses an encoded ML-DSA-65 public key.
### fn MLDSA65PrivateKeyFromBytes(data:list:byte) MLDSA65PrivateKey, error
MLDSA65PrivateKeyFromBytes parses an encoded ML-DSA-65 private key.
### fn NewMLDSA65PrivateKeyPKCS8DER(data:list:byte) MLDSA65PrivateKey, error
NewMLDSA65PrivateKeyPKCS8DER parses a raw or PKCS#8 ML-DSA-65 private key.
### fn MLDSA44SignInternal(key:MLDSA44PrivateKey, mu:list:byte, randomness:list:byte) list:byte, error
MLDSA44SignInternal signs a caller-supplied 64-byte representative.
### fn MLDSA44SignWithContext(key:MLDSA44PrivateKey, message:list:byte, context:list:byte, randomness:list:byte) list:byte, error
MLDSA44SignWithContext signs message with a context of at most 255 bytes.
### fn MLDSA44Sign(key:MLDSA44PrivateKey, message:list:byte, randomness:list:byte) list:byte, error
MLDSA44Sign signs message with an empty context. Randomness must contain 32 bytes.
### fn MLDSA44VerifyInternal(key:MLDSA44PublicKey, mu:list:byte, signature:list:byte) bool
MLDSA44VerifyInternal verifies a signature over a 64-byte representative.
### fn MLDSA44VerifyWithContext(key:MLDSA44PublicKey, message:list:byte, context:list:byte, signature:list:byte) bool
MLDSA44VerifyWithContext verifies message with a context of at most 255 bytes.
### fn MLDSA44Verify(key:MLDSA44PublicKey, message:list:byte, signature:list:byte) bool
MLDSA44Verify verifies a signature over message with an empty context.
### fn MLDSA44KeyGen(seed:list:byte) MLDSA44KeyPair, error
MLDSA44KeyGen derives an ML-DSA-44 key pair from a 32-byte seed.
### fn MLDSA44PublicKeyFromBytes(data:list:byte) MLDSA44PublicKey, error
MLDSA44PublicKeyFromBytes parses an encoded ML-DSA-44 public key.
### fn MLDSA44PrivateKeyFromBytes(data:list:byte) MLDSA44PrivateKey, error
MLDSA44PrivateKeyFromBytes parses an encoded ML-DSA-44 private key.
### fn NewMLDSA44PrivateKeyPKCS8DER(data:list:byte) MLDSA44PrivateKey, error
NewMLDSA44PrivateKeyPKCS8DER parses a raw or PKCS#8 ML-DSA-44 private key.
### fn MLDSA87SignInternal(key:MLDSA87PrivateKey, mu:list:byte, randomness:list:byte) list:byte, error
MLDSA87SignInternal signs a caller-supplied 64-byte representative.
### fn MLDSA87SignWithContext(key:MLDSA87PrivateKey, message:list:byte, context:list:byte, randomness:list:byte) list:byte, error
MLDSA87SignWithContext signs message with a context of at most 255 bytes.
### fn MLDSA87Sign(key:MLDSA87PrivateKey, message:list:byte, randomness:list:byte) list:byte, error
MLDSA87Sign signs message with an empty context. Randomness must contain 32 bytes.
### fn MLDSA87VerifyInternal(key:MLDSA87PublicKey, mu:list:byte, signature:list:byte) bool
MLDSA87VerifyInternal verifies a signature over a 64-byte representative.
### fn MLDSA87VerifyWithContext(key:MLDSA87PublicKey, message:list:byte, context:list:byte, signature:list:byte) bool
MLDSA87VerifyWithContext verifies message with a context of at most 255 bytes.
### fn MLDSA87Verify(key:MLDSA87PublicKey, message:list:byte, signature:list:byte) bool
MLDSA87Verify verifies a signature over message with an empty context.
### fn MLDSA87KeyGen(seed:list:byte) MLDSA87KeyPair, error
MLDSA87KeyGen derives an ML-DSA-87 key pair from a 32-byte seed.
### fn MLDSA87PublicKeyFromBytes(data:list:byte) MLDSA87PublicKey, error
MLDSA87PublicKeyFromBytes parses an encoded ML-DSA-87 public key.
### fn MLDSA87PrivateKeyFromBytes(data:list:byte) MLDSA87PrivateKey, error
MLDSA87PrivateKeyFromBytes parses an encoded ML-DSA-87 private key.
### fn NewMLDSA87PrivateKeyPKCS8DER(data:list:byte) MLDSA87PrivateKey, error
NewMLDSA87PrivateKeyPKCS8DER parses a raw or PKCS#8 ML-DSA-87 private key.
### fn MLKEM1024PublicKeyFromBytes(data:list:byte) MLKEM1024PublicKey, error
MLKEM1024PublicKeyFromBytes parses an encoded ML-KEM-1024 public key.
### fn MLKEM1024PrivateKeyFromBytes(data:list:byte) MLKEM1024PrivateKey, error
MLKEM1024PrivateKeyFromBytes parses an encoded ML-KEM-1024 private key.
### fn MLKEM1024KeyGen(seed:list:byte) MLKEM1024KeyPair, error
MLKEM1024KeyGen derives an ML-KEM-1024 key pair from a 64-byte seed.
### fn MLKEM1024Encapsulate(publicKey:MLKEM1024PublicKey, coins:list:byte) list:byte, list:byte, error
MLKEM1024Encapsulate encapsulates a 32-byte message seed to the public key.
### fn MLKEM1024Decapsulate(privateKey:MLKEM1024PrivateKey, ciphertext:list:byte) list:byte, error
MLKEM1024Decapsulate decapsulates a ciphertext and returns its shared key.
### fn MLKEM768PublicKeyFromBytes(data:list:byte) MLKEM768PublicKey, error
MLKEM768PublicKeyFromBytes parses an encoded ML-KEM-768 public key.
### fn MLKEM768PrivateKeyFromBytes(data:list:byte) MLKEM768PrivateKey, error
MLKEM768PrivateKeyFromBytes parses an encoded ML-KEM-768 private key.
### fn MLKEM768KeyGen(seed:list:byte) MLKEM768KeyPair, error
MLKEM768KeyGen derives an ML-KEM-768 key pair from a 64-byte seed.
### fn MLKEM768Encapsulate(publicKey:MLKEM768PublicKey, coins:list:byte) list:byte, list:byte, error
MLKEM768Encapsulate encapsulates a 32-byte message seed to the public key.
### fn MLKEM768Decapsulate(privateKey:MLKEM768PrivateKey, ciphertext:list:byte) list:byte, error
MLKEM768Decapsulate decapsulates a ciphertext and returns its shared key.
### fn P256GeneratePrivateKey() list:byte, error
P256GeneratePrivateKey samples a uniformly distributed P-256 scalar.
### fn P256Public(key:list:byte) list:byte, error
P256Public encodes the public point in uncompressed SEC 1 format.
### fn P256Shared(key:list:byte, peer:list:byte) list:byte, error
P256Shared validates the peer point and returns the fixed-width ECDH secret.
### fn NewRSAPrivateKey(modulus:list:byte, exponent:list:byte, privateExponent:list:byte) RSAPrivateKey, error
NewRSAPrivateKey imports n, e and d for compatibility. Signing requires
complete prime/CRT material from a PKCS#1 or PKCS#8 constructor.
### fn NewRSAPrivateKeyPKCS1DER(data:list:byte) RSAPrivateKey, error
NewRSAPrivateKeyPKCS1DER parses a PKCS#1 RSAPrivateKey DER value.
### fn NewRSAPrivateKeyPKCS8DER(data:list:byte) RSAPrivateKey, error
NewRSAPrivateKeyPKCS8DER parses a PKCS#8 PrivateKeyInfo containing RSA.
### fn RSASignSHA256(key:RSAPrivateKey, digest:list:byte) list:byte, error
RSASignSHA256 signs a SHA-256 digest with RSASSA-PKCS1-v1_5.
### fn RSASignSHA384(key:RSAPrivateKey, digest:list:byte) list:byte, error
RSASignSHA384 signs a SHA-384 digest with RSASSA-PKCS1-v1_5.
### fn RSASignSHA512(key:RSAPrivateKey, digest:list:byte) list:byte, error
RSASignSHA512 signs a SHA-512 digest with RSASSA-PKCS1-v1_5.
### fn RSASignPSSSHA256WithSalt(key:RSAPrivateKey, digest:list:byte, salt:list:byte) list:byte, error
RSASignPSSSHA256WithSalt signs a digest using RSA-PSS with a caller-supplied
32-byte salt. TLS callers obtain that salt from the CSPRNG.
### fn RSASignPSSWithSalt(key:RSAPrivateKey, digest:list:byte, salt:list:byte, hashBits:int64, mgfHashBits:int64) list:byte, error
RSASignPSSWithSalt signs a digest using RSA-PSS and caller-supplied salt.
The message and MGF1 hashes may independently use SHA-224/256/384/512.
### fn RSAVerifyPSSSHA256(key:RSAPublicKey, digest:list:byte, signature:list:byte) bool
RSAVerifyPSSSHA256 verifies an RSA-PSS signature with a 32-byte salt.
### fn RSAVerifyPSS(key:RSAPublicKey, digest:list:byte, signature:list:byte, hashBits:int64, mgfHashBits:int64, saltLength:int64) bool
RSAVerifyPSS verifies an RSA-PSS signature with the requested SHA-2 hashes
and exact non-negative salt length.
### fn NewRSAPublicKey(modulus:list:byte, exponent:list:byte) RSAPublicKey, error
NewRSAPublicKey builds an RSAPublicKey from big-endian modulus and exponent
byte slices, validating that the modulus is non-zero and the exponent is
odd and greater than one.
### fn RSAVerifySHA224(key:RSAPublicKey, digest:list:byte, signature:list:byte) bool
RSAVerifySHA224 verifies an RSASSA-PKCS1-v1_5 signature over a SHA-224
digest.
### fn RSAVerifySHA256(key:RSAPublicKey, digest:list:byte, signature:list:byte) bool
RSAVerifySHA256 verifies an RSASSA-PKCS1-v1_5 signature over a SHA-256
digest.
### fn RSAVerifySHA384(key:RSAPublicKey, digest:list:byte, signature:list:byte) bool
RSAVerifySHA384 verifies an RSASSA-PKCS1-v1_5 signature over a SHA-384
digest.
### fn RSAVerifySHA512(key:RSAPublicKey, digest:list:byte, signature:list:byte) bool
RSAVerifySHA512 verifies an RSASSA-PKCS1-v1_5 signature over a SHA-512
digest.
### fn SHA224(data:list:byte) list:byte
SHA224 returns the SHA-224 digest of data.
### fn SHA256(data:list:byte) list:byte
SHA256 returns the SHA-256 digest of data.
### fn SHA256RangeInto(data:list:byte, start:int64, count:int64, output:list:byte, offset:int64) bool
SHA256RangeInto writes the digest of count bytes at start into 32 bytes at
offset. Invalid extents return false before any bytes are written.
### fn SHA384(data:list:byte) list:byte
SHA384 returns the SHA-384 digest of data.
### fn SHA512(data:list:byte) list:byte
SHA512 returns the SHA-512 digest of data.
### fn SHA3_256(input:list:byte) list:byte
SHA3-256 returns the fixed-length SHA3-256 digest.
### fn SHA3_512(input:list:byte) list:byte
SHA3-512 returns the fixed-length SHA3-512 digest.
### fn SHAKE128(input:list:byte, length:int64) list:byte, error
SHAKE128 returns length bytes from SHAKE128.
### fn SHAKE256(input:list:byte, length:int64) list:byte, error
SHAKE256 returns length bytes from SHAKE256.
### fn NewTrustStore() TrustStore
NewTrustStore returns an empty TrustStore.
### fn X25519(scalar:list:byte, uCoordinate:list:byte) list:byte, error
X25519 computes the Curve25519 scalar multiplication of scalar and uCoordinate.
### fn X25519Public(privateKey:list:byte) list:byte, error
X25519Public derives the 32-byte X25519 public key for privateKey.
### fn X25519Shared(privateKey:list:byte, peerPublicKey:list:byte) list:byte, error
X25519Shared computes the 32-byte shared secret from privateKey and peerPublicKey.
### fn ParseX509(data:list:byte) X509Certificate, error
ParseX509 parses a DER-encoded X.509 certificate.
### fn VerifyX509Signature(cert:X509Certificate, issuerKey:RSAPublicKey) bool
VerifyX509Signature reports whether cert's RSA signature verifies against
the issuer's public key.
### fn VerifyX509ECDSASignature(cert:X509Certificate, issuerKey:ECDSAPublicKey) bool
VerifyX509ECDSASignature verifies a certificate signed by a P-256 issuer.
### fn VerifyX509Ed25519Signature(cert:X509Certificate, issuerKey:Ed25519PublicKey) bool
VerifyX509Ed25519Signature verifies an Ed25519-signed certificate.
### fn VerifyX509MLDSA65Signature(cert:X509Certificate, issuerKey:MLDSA65PublicKey) bool
VerifyX509MLDSA65Signature verifies an ML-DSA-65-signed certificate.
### fn VerifyX509MLDSA44Signature(cert:X509Certificate, issuerKey:MLDSA44PublicKey) bool
VerifyX509MLDSA44Signature verifies cert's ML-DSA-44 signature against issuerKey.
### fn VerifyX509MLDSA87Signature(cert:X509Certificate, issuerKey:MLDSA87PublicKey) bool
VerifyX509MLDSA87Signature verifies cert's ML-DSA-87 signature against issuerKey.
### fn VerifyX509ChainForPurpose(leaf:X509Certificate, intermediates:list:X509Certificate, roots:list:X509Certificate, now:int64, client:bool) bool
VerifyX509Chain validates a leaf against explicitly supplied intermediates
and trust anchors. It deliberately does not discover roots or consult a
platform trust store; the caller controls the trust boundary. A configured
trust anchor may omit BasicConstraints because trust is established by the
anchor list itself, while every traversed intermediate must identify as a
CA and permit certificate signing.
### fn VerifyX509Chain(leaf:X509Certificate, intermediates:list:X509Certificate, roots:list:X509Certificate, now:int64) bool
VerifyX509Chain validates a server certificate chain against roots at Unix time now.
### fn VerifyX509ClientChain(leaf:X509Certificate, intermediates:list:X509Certificate, roots:list:X509Certificate, now:int64) bool
VerifyX509ClientChain validates a client certificate chain against roots at Unix time now.
## Methods

### IsUniversal(DerValue, number:int64) bool
IsUniversal reports whether the value has the given universal tag number.
### IsSequence(DerValue) bool
IsSequence reports whether the value is a constructed SEQUENCE.
### IsSet(DerValue) bool
IsSet reports whether the value is a constructed SET.
### Child(DerValue, index:int64) DerValue
Child returns the child at index, or nil when out of range.
### AddDER(TrustStore, data:list:byte) error
AddDER parses a DER-encoded certificate and adds it to the roots unless
an identical certificate is already present.
### AddPEM(TrustStore, text:string) error
AddPEM parses every CERTIFICATE block in the PEM text and adds unique
decoded certificates to the roots. Platform bundles interleave comments
and textual certificate dumps between blocks, so anything outside the
markers is ignored. A block that decodes or parses is skipped rather than
discarding the whole bundle; only an unterminated block is a hard error.
### LoadFileSystem(TrustStore, store:fs.FileSystem, paths:list:string) error
LoadFileSystem reads each path from the fs.FileSystem and adds every
unique PEM certificate it contains to the roots.
### Verify(TrustStore, leaf:X509Certificate, intermediates:list:X509Certificate, now:int64) bool
Verify reports whether leaf chains to a root in the store via the
intermediates and is valid at the epoch now.
### VerifyClient(TrustStore, leaf:X509Certificate, intermediates:list:X509Certificate, now:int64) bool
VerifyClient verifies a certificate chain for TLS client authentication.
### MatchesHostname(X509Certificate, host:string) bool
MatchesHostname reports whether the certificate's DNS names or common
name match host, ignoring trailing dots and case.
### DER(X509Certificate) list:byte
DER returns the raw DER-encoded bytes of this X.509 certificate.
### ValidAt(X509Certificate, epoch:int64) bool
ValidAt reports whether the certificate is valid at the given epoch.
### AllowsServerAuth(X509Certificate) bool
AllowsServerAuth reports whether the certificate's key usage permits TLS
server authentication.
### AllowsClientAuth(X509Certificate) bool
AllowsClientAuth reports whether the certificate's key usage permits TLS
client authentication.
## Constants

### const CertificateKeyEd25519:int64
CertificateKeyAlgorithm selects the private-key algorithm used by the
certificate generator.
### const CertificateKeyECDSAP256:int64
CertificateKeyECDSAP256 selects an ECDSA P-256 key for certificate generation.
### const CertificateKeyRSA2048:int64
CertificateKeyRSA2048 selects an RSA-2048 key for certificate generation.
### const CertificateSelfSigned:int64
CertificateKind selects whether the returned certificate is self-signed or
accompanied by a local CA and leaf certificate.
### const CertificateLocalCA:int64
CertificateLocalCA selects a CA-capable certificate profile.
## Types

### AESKey
AESKey holds the expanded round keys for hardware AES-128, AES-192 or AES-256.
### DerValue
DerValue is one parsed DER element, retaining its encoded bytes and
decoded children.
### GeneratedCertificate
GeneratedCertificate contains DER values for a certificate and its key.
Local-CA generation also fills in the CA fields.
### ECDSAPoint
ECDSAPoint is a P-256 point used for X.509 and TLS 1.3 public-key
verification. The implementation uses the shared variable-time BigInt
backend, so it must not be used for private-key operations.
### ECDSAPublicKey
ECDSAPublicKey holds an uncompressed P-256 ECDSA public key.
### ECDSAPrivateKey
ECDSAPrivateKey holds a P-256 ECDSA private scalar and its public key.
### ECDSAField
ECDSAField represents a P-256 prime-field element.
### Ed25519Point
Ed25519Point is a public verification point using fixed-limb field
arithmetic. BigInt coordinates are retained for public-key compatibility.
### Ed25519PublicKey
Ed25519PublicKey holds a 32-byte RFC 8032 Ed25519 public key.
### Ed25519PrivateKey
Ed25519PrivateKey holds a 32-byte Ed25519 seed and derived public key.
### Ed25519Field
Ed25519Field represents an element of GF(2^255 - 19).
### Ed25519FixedPoint
Ed25519FixedPoint stores precomputed base-point multiples for Ed25519 signing.
### Ed25519PrivatePoint
Complete extended Edwards addition, RFC 8032 section 5.1.4. Private
multiplication always executes 256 double/add/selected rounds.
### Field25519Element
Field25519Element represents an element of GF(2^255 - 19) in 5-limb form.
### MLDSA65PublicKey
MLDSA65PublicKey holds an encoded FIPS 204 ML-DSA-65 public key.
### MLDSA65PrivateKey
MLDSA65PrivateKey holds an encoded FIPS 204 ML-DSA-65 private key.
### MLDSA65KeyPair
MLDSA65KeyPair pairs an ML-DSA-65 public and private key.
### MLDSA44PublicKey
MLDSA44PublicKey holds an encoded FIPS 204 ML-DSA-44 public key.
### MLDSA44PrivateKey
MLDSA44PrivateKey holds an encoded FIPS 204 ML-DSA-44 private key.
### MLDSA44KeyPair
MLDSA44KeyPair pairs an ML-DSA-44 public and private key.
### MLDSA87PublicKey
MLDSA87PublicKey holds an encoded FIPS 204 ML-DSA-87 public key.
### MLDSA87PrivateKey
MLDSA87PrivateKey holds an encoded FIPS 204 ML-DSA-87 private key.
### MLDSA87KeyPair
MLDSA87KeyPair pairs an ML-DSA-87 public and private key.
### MLKEM1024PublicKey
MLKEM1024PublicKey is an encoded ML-KEM-1024 encapsulation key.
### MLKEM1024PrivateKey
MLKEM1024PrivateKey is an encoded ML-KEM-1024 decapsulation key.
### MLKEM1024KeyPair
MLKEM1024KeyPair contains an ML-KEM-1024 public and private key.
### MLKEM768PublicKey
MLKEM768PublicKey is an encoded ML-KEM-768 encapsulation key.
### MLKEM768PrivateKey
MLKEM768PrivateKey is an encoded ML-KEM-768 decapsulation key.
### MLKEM768KeyPair
MLKEM768KeyPair contains an ML-KEM-768 public and private key.
### P256PrivatePoint
Jacobian P-256 arithmetic. Exceptional additions are computed and selected
by masks; private scalars never control the operation schedule.
### PrivateModulus
### RSAPublicKey
RSAPublicKey holds an RSA public key for signature verification.
### RSAPrivateKey
RSAPrivateKey holds the components required for RSA signing. The remaining
CRT components are retained when a DER key provides them so malformed key
structures can be rejected before use.
### RsaModulus
### RSAPrivateMaterial
Key import and validation are separate from fixed-width private operations.
As with PKCS#1, supplied p and q must be primes. The output verification
below fails closed for invalid factors and arithmetic faults.
### Sha256
Sha256 provides incremental SHA-256 hashing with a single retained block.
### Sha512
Sha512 provides incremental SHA-512 hashing.
### TrustStore
TrustStore owns an explicit set of certificate roots. Loading is separated
from storage so the same parser works with generated embedded assets and
configured files on disk.
### X509Certificate
X509Certificate holds the parsed fields of one X.509 certificate.
### X509PathSearch
Bound both path depth and candidate exploration, including failed signatures.
