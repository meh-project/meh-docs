# ENBU bundle format, version 1

ENBU stores applications, resources and installation archives in
[IFF 2026](iff-2026.md). Its framing is independent of the operating system.
ENCL supplies the executable wire format, and the consuming system supplies
ABI, resource decoding, key trust and installation policy.

## Object layout

The IFF64BIT root type is `ENBUNDLE`. FLEXFORM and EA IFF 85 use `ENBU`.
The FORM is the only root and consumes the entire ENBU file in all three
IFF representations. An application can consist of an ordinary `ENCL` and
`ICON` chunk. A distribution can contain nested `ENBU` and `ENCL` forms.
An ENCL form contains exactly one ordinary ENCL payload. A nested form's
optional `NAME` control names it in the parent's scope.

The spellings below are ASCII. IFF64BIT and EA IFF 85 right-pad identifiers
with spaces to eight and four bytes respectively. FLEXFORM uses the
spelling as written. EA IFF 85 supports only roles that fit four bytes.
ENBU's fixed-width token rules apply to ENBU roles. The underlying IFF
parser retains every identifier byte.

| ID | Purpose |
|---|---|
| `ENCL` | Opaque ENCL executable bytes |
| `ICON` | Application icon, with interpretation agreed by the application and host |
| `IMGE` | Image with a representation-independent application contract |
| `PNG`, `WEBP`, `JPEG` | Resources contractually using the indicated encoding |
| `DATA` | General bytes |
| `META` | Opaque application or installer policy data |
| `CMPR` | A compressed resource with its exact encoding retained |
| `NAME` | Name of this object, encoded as UTF-8 without a length prefix |
| `REQS` | Mandatory control capabilities |
| `HASH` | Unsigned content checks |
| `MANF` | Canonical logical manifest |
| `SIGN` | Selective signature |
| `SEAL` | Complete-content signature |
| `INDX` | Optional physical lookup index |

All multibyte integers inside ENBU control records and resource envelopes
are unsigned little-endian, including in a classic IFF bundle. A counted
string is a u16 byte count followed by that many bytes of valid UTF-8.
Strings have no NUL bytes or Unicode normalisation. A name has up to 4,096
bytes. Byte equality is case-sensitive.

The payload of an ordinary standard entry begins with a counted name
followed by its unmodified content. A zero count leaves the entry unnamed.
Names such as `toolbar/save` are opaque identifiers. An installer applies
its own path policy when mapping names to paths. A name is unique across
the immediate entries of one object. Child bundles have independent
scopes. Anonymous entries remain visible in physical order.

A role beginning with `X-` followed by an uppercase token can carry a
named application extension using the same envelope. Other unknown chunks
remain opaque.

Each control occurs at most once per object. A REQS record is version byte
1 followed by counted mandatory capability names. Version 1 capability
names are the control IDs `HASH`, `MANF`, `SIGN`, `SEAL` and `INDX`.
A reader rejects unknown mandatory capabilities and missing required
records. When making an authenticated decision, the consumer verifies any
required cryptographic controls with trusted keys. Unknown optional
chunks can be skipped or copied as opaque IFF data.

## Resource lookup and policy

A reader can index chunk headers and entry names while leaving payloads
in a seekable source. INDX is version byte 1 followed by pairs of a
counted name and a u64 chunk-header offset relative to the containing FORM header.
The index may contain a subset of named entries. Each pair must
refer to a unique actual immediate child at the indicated boundary,
and must match the child's name. Index positions do not participate
in content identity.
Readers validate the index in bounded reads from the source.

`BundleEncoder.ReserveIndex` reserves an INDX before the root's entries.
Supply the named immediate entries to include. The root's optional NAME
comes first when present. The writer records offsets as it writes resources
and nested objects, then fills the index at finish. Every listed
name must appear. The resource payloads are written in a single pass.

`RewriteIndex` adds or regenerates the root's index as its first child.
It calculates the new offsets and streams existing chunk bodies to a
separate seekable destination. The new index covers every named immediate
entry, including nested objects. Inner indexes and control payloads
retain their original bytes.
Metadata, executable, resource and projection rewrites regenerate an existing
index at its position among retained root children.

`OpenResources` opens a seekable reader for ordinary named root entries.
It reads root headers and the immediate children of nested ENBU and ENCL
forms to find their names. For other forms, it checks the enclosing header
and skips the contents. It validates root capabilities, unique names and
any INDX against the discovered entries. The reader retains named entries
instead of an IFF tree. `ResourceReader.Read` seeks to the selected
payload and applies separate stored and decoded size limits.
`ResourceReader.ReadRange` reads a subrange of an uncompressed resource. Use the
full `Bundle` API for nested traversal and authentication.

META contents belong to a policy schema. A distribution may carry shared
policy for entries lacking their own policy. To declare this, give each
participating ENCL or nested ENBU entry a `POLICY` relationship to the same
named META entry. This binds the association when the manifest is signed.
The META declaration determines whether the policy bytes are authenticated.

Application requests, installer policy and administrator restrictions
are separate authorities.
The consumer enforces precedence and decides which keys an application
can set. Leaving a META outside a signature makes it mutable. To allow
mutable META in a sealed object, the seal manifest names it explicitly.

A CMPR entry has the ordinary name envelope. Its content is version byte 1,
algorithm byte 1, the counted original resource role, a u64 decoded size,
and one RFC 1950 zlib stream. Decode with separate stored and reconstructed
size limits and require the exact decoded size. The Meh reader checks the
stored size first. For a large stored entry it checks the decoded size in
a bounded header read before fetching the full entry. ENCL, META and CMPR
are ineligible as original roles. The default digest covers stored CMPR
content. A logical resource declaration binds the decoded role and the
original encoded bytes. Decoding restores the same PNG, WEBP, JPEG or
other resource encoding.

IMGEs may be transformed only under an agreed fidelity contract preserving
dimensions, alpha, colour interpretation and animation where applicable.
Encoded PNG, WEBP and JPEG entries retain the specified encoding. Code
compression and reconstructed executable identity belong to ENCL.
ENBU can reference such identities through an explicit digest scheme.

## Identities and manifests

The default digest is SHA-256 over the entry's exact content bytes. The
entry's name envelope and IFF chunk header are outside that digest and
are bound separately by a manifest. An ordinary ENCL entry hashes its
original ENCL bytes. A nested entry hashes its IFF payload beginning at
its encoded type. A nested object's payload can contain its own integrity
records. A manifest references immediate entries only and never hashes its
own HASH, MANF, SIGN or SEAL control.

HASH and MANF use the same record layout. HASH is unsigned. The first byte
is the manifest version, followed by a u32 record count and that many
records. Version 1 is used when no entry declares relationships or tuning. Each record
starts with these fields in order.

| Field | Encoding |
|---|---|
| Entry name | Counted, non-empty |
| Entry role | Counted, uppercase ASCII role token |
| Logical executable name | Counted, empty for a non-variant |
| Architecture and ABI | Two counted strings, both empty for a non-variant |
| Required CPU features | u16 count followed by counted, non-empty feature names |
| Flags | u8 bit 0 required, bit 1 mutable META, bit 2 permits variant filtering, bit 3 nested form |
| Digest mode | u8, 1 for exact SHA-256, 2 for ENCL logical SHA-256, 3 for resource logical SHA-256, 0 for explicitly mutable META |
| Digest | 32 bytes, zero for mutable META |

Records are sorted by bytewise entry name. Feature names are sorted
bytewise and unique. Reserved flag bits are zero. A variant uses role ENCL,
a logical executable name, architecture and ABI. Every feature token is a
required capability supplied by the consumer. A variant may opt into filtering.
Mutable entries have role META and no variant descriptors. A verifier
does not count their bytes as authenticated.

Version 2 appends a u16 relationship count to each record after its digest.
Each relationship consists of a counted kind and a counted target name.
The kind is a non-empty ASCII token of up to 255 bytes, using
`A–Z`, `0–9`, hyphen or underscore. Each target names a different
declaration in the same manifest. The record owning the relationship is
its source. Pairs are sorted first by the kind and then by the target's
UTF-8 bytes. Duplicate pairs are invalid. A version 2 manifest must
contain at least one relationship.

Version 3 uses the version 2 record layout and appends one counted tuning
label after each record's relationships. An empty label declares no tuning.
Only executable variants may give a non-empty label. At least one variant
must declare tuning to use version 3. The canonical tuning bytes participate
in identity and signing. Older versions have no tuning labels.

`POLICY` is valid once per ENCL or nested ENBU source and names a META
target. Other kinds carry semantics defined by the consuming application.
The declaration flags determine whether an entry is required or
filterable. Consumers resolve links against entries present in the
current bundle and apply their own policy schema and authority rules.
The canonical relationship bytes participate in identity and signing.

Mode 2 applies to ordinary ENCL entries. Nested forms use exact digests
so that independent object metadata stays bound. The shared ENCL codec
implements the [COCO transport representation](encl-transport.md).

Mode 2 uses the SHA-256 identity produced by an ENCL-specific verifier
from its validated reconstructed executable. ENBU requires that verifier
to recognise the ENCL version and validate the reconstructed identity.
A verifier without that capability fails mode 2. Transformations may
preserve a mode 2 identity only when the ENCL schema defines the same
identity across both representations. Representation-independent image
digests can be added by defining another digest mode.

Mode 3 applies to ordinary compressible resources. The declaration names
the original resource role, such as `PNG`, and hashes the original encoded
resource bytes with SHA-256. The entry may store those bytes directly or
in a `CMPR` envelope with the declared role and exact reconstructed length.
For verification, each stored and reconstructed size must fit the caller's
limit. The same declaration can authenticate both storage representations.
Pixel transcoding or altering the encoded resource changes its digest.

A bundle identity is SHA-256 of the ASCII bytes `ENBU-MANF-v1`, one zero
byte and the canonical MANF bytes. It identifies the logical manifest
without establishing which entries are present or who created them.
[SHA-256 is specified in FIPS 180-4](https://csrc.nist.gov/pubs/fips/180-4/upd1/final).

## Authentication

Both authentication records contain version byte 1, algorithm byte 1,
the 32-byte SHA-256 digest of the raw 32-byte Ed25519 public key, and
a 64-byte Ed25519 signature. Callers supply acceptable public keys. The
signature message is the ASCII domain `ENBU-SIGN-v1` or `ENBU-SEAL-v1`,
one zero byte, and the canonical MANF bytes. The domains are distinct.
[Ed25519 is specified in RFC 8032](https://www.rfc-editor.org/rfc/rfc8032).

A selective signature requires every mandatory manifest entry. Each
present referenced entry must match its name, role and digest.
Unrelated objects may remain present. A successful result identifies
the objects whose contents were authenticated.

A complete seal adds the requirement that each immediate entry be
declared. Only an explicit mutable META record can authorise contents
without a digest. Additional, anonymous and duplicate objects fail.
The root of a sealed object has no NAME or REQS controls. These fields
can be authenticated as ordinary metadata or through an enclosing
manifest that hashes the nested object payload. MANF, HASH, SIGN, SEAL
and INDX are auxiliary control records. HASH does not supersede MANF.
A strict seal and a selective signature are different verification
results even when the package happens to have no extra objects.

## Variants and installation projection

Variants are grouped by logical executable name. Selection filters by
matching architecture and ABI and requires every declared CPU feature.
Among compatible variants, prefer the one with the most required features.
At equal feature counts, prefer a variant whose tuning label exactly matches
the optional non-empty preference supplied by the consumer. Resolve any
remaining tie by bytewise entry-name order. Consumers may impose further
ABI or loader constraints. The Meh library exposes the preference as
`Target.Tuning` for variant selection and projection writing.

A portable installation can retain the complete bundle. A filtered
installation keeps the original signed MANF and SEAL as evidence of
the original declaration. A projection verifier permits omission only
of variants marked filterable. Every declared executable group must
retain exactly one authenticated variant compatible with the target.
The verifier validates every retained authenticated entry and rejects
undeclared additions. A successful result reports projected authenticity.

`RewriteProjection` selects one preferred compatible variant from each
executable group using the MANF bytes authenticated by the distribution
seal. A compatible non-filterable variant takes precedence. The rewrite
requires a compatible executable in every group and the filterable flag
on each omitted variant. The writer copies retained
objects and preserves the original MANF, SIGN and SEAL records. It removes
the omitted objects and relationships that target them from any unsigned
HASH declaration. This includes optional variants already absent from the
distribution. It regenerates
an existing INDX. Use `VerifyProjection` with the target and
accepted keys to verify the staged output before publishing. An original
SIGN record can still refer to required objects omitted from the projection.

The host command `enbu project BUNDLE OUTPUT ARCH ABI PUBLIC-KEY` accepts
additional `--feature NAME` and `--key FILE` options and an optional
`--tuning LABEL` for the compatible-variant tie break. Key files contain raw
32-byte Ed25519 public keys. The tool verifies the original seal and the
staged projection before atomically publishing OUTPUT, which may be the
input path. Its verification limit is 64 MiB per entry.

Optimisation tooling verifies a transformed object's digest and the
applicable authentication before replacing published output. New encodings,
higher-level policy interpretation, key trust and atomic installation
remain the responsibilities of the relevant format or host service.

## Meh interfaces

Import `formats/enbu` for memory and seekable readers, the writer, resource
lookup, digest verification and the signature, seal and projection APIs.
The executable identity interface accepts a version-aware ENCL verifier
supplied by the consumer. Codecs for transformed ENCL representations are
defined separately.

`DecodeManifest` exposes each declaration's `Relationships`. Use
`Bundle.Find` to resolve a relationship target in the current bundle.

Entry reads and digests require an entry from the same open IFF document.
An enclosing bundle can read entries from its nested objects because they
share that document.

`CopyObject` streams a named immediate ENBU or ENCL entry to a separate,
empty sink with a caller-supplied output limit. A nested ENBU becomes a
standalone file in its original IFF codec. Its FORM bytes, including its
own controls and relative index, are preserved. An ENCL object yields its
stored executable bytes, whether stored directly or wrapped in an ENCL
form. The wrapper's metadata remains in the distribution. Use
`formats/enbu/encl.Executable` when the loader needs validated executable
bytes reconstructed from COCO. Keep the source stable while verifying and
extracting. An extracted object's authentication can depend on the original
distribution's manifest and seal.

`CopyObjectForm` streams a named nested ENBU or ENCL as a standalone form.
It preserves the codec, metadata, index and stored payload. The copy limit
includes the standalone framing. Use `ExecutableForm` on a parsed standalone
ENCL form to inspect its entries and metadata.

Import `formats/enbu/wire` for allocation-free lookup of an immediate named
resource in a mapped or seekable object. It validates the requested framing and
reports mandatory capabilities to the caller. `Find` accepts an exact
wire identifier. `FindRole` accepts a logical role and supplies the fixed
width padding for the detected codec. `FindRoleSource` uses the same lookup
with a synchronous IFF wire reader. A lookup requires a non-empty, valid
UTF-8 name with no NUL bytes. It scans headers and matching names and returns
the stored payload range. The caller reads that range separately.

The Ennui SDK's `ennuibundle.Resource` wraps `FindRole` for caller-mapped
bytes and returns a borrowed address, size and SDK status. Use the full
schema reader and an accepted verification key to make authentication decisions.

The host command `enbu verify BUNDLE` checks the available integrity controls.
With a SIGN or SEAL, supply one or more `--key FILE` arguments. Add
`--target ARCH ABI` and any `--feature NAME` arguments to verify a filtered
projection. The report distinguishes HASH, SIGN, SEAL and PROJECTION
verification and lists hashed or authenticated entry names as JSON strings.
Only accepted-key results include the hexadecimal MANF identity and key ID.
Library callers obtain the same authenticated identity from
`Verification.ManifestIdentity`. Compare it with a trusted expected identity
when binding a file to a particular application or distribution.

`Verification.ReadResource` reads a resource covered by the result.
It authenticates the captured bytes against the stored or logical digest
before returning the decoded resource, with separate size limits for the
stored and decoded bytes. The caller keeps the source open for the read.
Unsigned resources and mutable metadata are outside this API's coverage.
`VerifiedDeclaration` returns a copy of the checked declaration.

`Verification.ReadResourceRange` handles large uncompressed entries. It
hashes the whole entry in bounded blocks and keeps only the requested
subrange in memory. Its size limit applies to the whole entry, and an
authentication failure returns no bytes.

The host command `enbu extract BUNDLE NAME OUTPUT` extracts one named
immediate object. It emits a standalone ENBU with its original FORM
bytes, or validates and reconstructs loader-ready ENCL from direct or
wrapped storage. Each verified entry, captured object and reconstructed
output is limited to 64 MiB. The source archive cannot be the output.

Use `enbu extract-form BUNDLE NAME OUTPUT` to preserve the original nested
ENCL or ENBU form. This keeps an ENCL wrapper's NAME, META and stored
executable representation intact. The command requires a nested form.

Supply repeatable `--key FILE` options for signed or sealed input.
The selected object must be covered by the verified manifest. For a
filtered installation, also supply `--target ARCH ABI` and the applicable
`--feature NAME` options. The tool checks the selected bytes against the
verified declaration before publishing atomically. Distribution
authentication is evidence for the extraction and remains in the source
archive.

`enbu extract-variant BUNDLE GROUP OUTPUT --key FILE --target ARCH ABI`
verifies the distribution's SIGN or SEAL, selects a compatible executable
from the authenticated declarations for GROUP, and publishes its validated
loader-ready bytes. Pass the available features with repeatable
`--feature NAME` options. Use named extraction with a target for an existing
filtered installation. Meh callers can select from a verification result
with `Verification.SelectVariant`, which returns a copy of the declaration.

The host tool provides `enbu meta BUNDLE NAME` and
`enbu set-meta BUNDLE NAME PAYLOAD OUTPUT`. Supply a repeatable
`--key FILE` for signed or sealed bundles. Each file contains a raw
32-byte Ed25519 public key accepted by the caller. For a target-filtered
installation, also supply `--target ARCH ABI` and any relevant
`--feature NAME` options. The tool verifies projected authenticity in
that case and keeps the distribution's original signature records as evidence.

A key supplied to a metadata or compression edit requires a valid
signature or seal from an accepted key. An unsigned bundle can be edited
without supplying a key.

Metadata rewriting checks whether the manifest allows the edit, preserves
the integrity records and regenerates an existing index. The tool verifies
applicable integrity checks on the source and on the staged output before
publication. Each verified entry is subject to a 64 MiB limit.

`enbu compress-code BUNDLE NAME OUTPUT [PUBLIC-KEY ...]` rewrites a named
ordinary ENCL 3 entry into its COCO transport representation. It accepts one
raw 32-byte Ed25519 public key per key file. Key files can appear as
positional arguments or as repeatable `--key FILE` options. The tool preserves
the input integrity records and verifies applicable controls before editing
and on the staged output. It checks the reconstructed executable identity,
regenerates an existing index and publishes by renaming the staged file. OUTPUT
may be the input path. The tool limits each executable representation and
verified entry to 64 MiB.

Any HASH or MANF declaration for the selected entry must use the ENCL logical
digest mode and match the reconstructed bytes. For applications performing
their own staging, `formats/enbu/encl` provides `RewriteCompressed`. Callers
verify authentication with their accepted keys before publishing.

`enbu compress-resource BUNDLE NAME OUTPUT [PUBLIC-KEY ...]` wraps the
original encoded resource in CMPR and uses the same bounds, authenticated
staging and atomic publication as `compress-code`. A HASH or MANF
declaration for the resource must use mode 3 and match the original role
and reconstructed bytes. Library callers can use `DigestResource` to obtain
the original role and digest and `RewriteResource` to wrap or unwrap a
resource on a separate sink.

For either compression command, pass `--target ARCH ABI` and relevant
`--feature NAME` options when editing a target-filtered installation.
The tool verifies projected authenticity against the retained variants and
the original signed manifest. It preserves the original signature and seal
records, the projected HASH, and the selected object set.
