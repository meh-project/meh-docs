# scrub

## Functions

### fn ScrubBytes(input:list:byte, policy:Policy) list:byte, list:Finding
ScrubBytes scans input and redacts all findings meeting policy in a single linear pass.
Returns the scrubbed byte slice and the subset of findings that were redacted.
### fn ScrubString(input:string, policy:Policy) string, list:Finding
ScrubString scans a UTF-8 string and redacts all findings meeting policy.
Returns the scrubbed string and the subset of findings that were redacted.
### fn NewStreamScrubber(opts:ScanOptions, policy:Policy) StreamScrubber
NewStreamScrubber constructs a StreamScrubber for chunked streams.
### fn NewScanner(opts:ScanOptions) Scanner
NewScanner constructs a reusable Scanner with the provided ScanOptions (or defaults when nil).
### fn ScanBytes(input:list:byte, opts:ScanOptions) list:Finding
ScanBytes scans input once and returns sorted, non-overlapping findings.
### fn ScanString(input:string, opts:ScanOptions) list:Finding
ScanString scans a UTF-8 string once and returns sorted, non-overlapping findings.
### fn DefaultScanOptions() ScanOptions
DefaultScanOptions returns a ScanOptions configured with all kinds enabled and MinConfidence 1.
### fn DefaultPolicy() Policy
DefaultPolicy returns a Policy configured with ConfidenceMedium and ModeTag.
### fn KindName(kind:uint32) string
KindName returns the short canonical tag name for a single Kind constant.
## Methods

### Reset(StreamScrubber)
Reset discards any buffered carry-over bytes and resets the internal scanner.
### Write(StreamScrubber, chunk:list:byte) list:byte
Write appends chunk, scrubs the safe prefix, and holds back a bounded tail for the next chunk.
### Flush(StreamScrubber) list:byte
Flush scrubs and returns any remaining buffered bytes at end-of-stream.
### Reset(Scanner)
Reset clears internal reusable buffers without releasing their capacity.
### Scan(Scanner, input:list:byte) borrow(self):list:Finding
Scan scans input and returns sorted, non-overlapping findings borrowed from the scanner.
### Scrub(Scanner, input:list:byte, policy:Policy) list:byte
Scrub scans input and applies policy in a single linear pass.
## Constants

### const KindPrivateKey:uint32
KindPrivateKey matches PEM and OpenSSH private key blocks.
### const KindProviderKey:uint32
KindProviderKey matches self-identifying provider-prefixed tokens (e.g. ghp_, AKIA, sk_live_).
### const KindJWT:uint32
KindJWT matches three-segment base64url JSON Web Tokens.
### const KindAuthHeader:uint32
KindAuthHeader matches credential values in Authorization, X-Api-Key, and Cookie headers.
### const KindURLCred:uint32
KindURLCred matches passwords embedded in scheme://user:pass@host URLs.
### const KindPassword:uint32
KindPassword matches contextual key-value secrets (password, secret, token, api_key, etc.).
### const KindEmail:uint32
KindEmail matches RFC-style email addresses.
### const KindCard:uint32
KindCard matches Luhn-valid payment card numbers (13-19 digits).
### const KindIBAN:uint32
KindIBAN matches ISO 7064 mod-97 valid IBANs.
### const KindHighEntropy:uint32
KindHighEntropy matches standalone uncontextualised high-entropy blobs.
### const KindAll:uint32
KindAll enables all finding kinds.
### const ModeTag:uint8
ModeTag replaces matched spans with [REDACTED:<kind>].
### const ModeMask:uint8
ModeMask replaces matched spans with asterisks.
### const ModePartial:uint8
ModePartial keeps safe prefix/suffix hints (e.g. j***@example.com, ghp_****9f2a).
### const ModeTokenize:uint8
ModeTokenize replaces matched spans with a keyed SipHash-2-4 token ([REDACTED:<kind>#a3f9c1]).
### const ConfidenceLow:uint8
ConfidenceLow is the preset threshold for low-confidence findings.
### const ConfidenceMedium:uint8
ConfidenceMedium is the preset threshold for medium-confidence findings.
### const ConfidenceHigh:uint8
ConfidenceHigh is the preset threshold for high-confidence findings.
### const ConfidenceCertain:uint8
ConfidenceCertain is the preset threshold for certain findings.
## Types

### StreamScrubber
StreamScrubber scrubs chunked byte streams while carrying over a bounded tail across
chunk boundaries so secrets split across reads are still detected.
### Scanner
Scanner is a reusable per-message/per-line secret and PII scanner.
It reuses its internal findings and scratch buffers across calls via clear().
### Finding
Finding describes a single detected secret or PII span in the input.
### ScanOptions
ScanOptions configures which detectors run and which findings are retained.
### Policy
Policy configures how matched findings are redacted.
