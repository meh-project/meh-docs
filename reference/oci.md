# oci

## Functions

### fn BuildLayerWithOptions(entries:list:tar.Entry, createdBy:string, opts:tar.WriteOptions) LayerBlob, error
BuildLayerWithOptions packages entries as a gzip-compressed OCI layer using
opts (defaulting to tar.DefaultWriteOptions() when opts is nil).
### fn BuildLayer(entries:list:tar.Entry, createdBy:string) LayerBlob, error
BuildLayer packages entries as a deterministic gzip-compressed OCI layer.
### fn BuildCARootsLayer(customPath:string) LayerBlob, error
BuildCARootsLayer creates a dedicated layer containing PEM root certificates
at /etc/ssl/certs/ca-certificates.crt and symlink /etc/ssl/cert.pem.
### fn BuildAppLayerWithOptions(binaryPath:string, binDest:string, copies:list:CopyEntry, opts:tar.WriteOptions) LayerBlob, error
BuildAppLayerWithOptions creates an application layer containing the binary
(mode 0755) and any additional CopyEntry items using opts.
### fn BuildAppLayer(binaryPath:string, binDest:string, copies:list:CopyEntry) LayerBlob, error
BuildAppLayer creates the application layer containing the binary (mode 0755)
and any additional CopyEntry items.
### fn BuildImage(s:ImageSpec, targets:list:TargetBinary) ImageArchive, error
BuildImage assembles a single-arch or multi-arch OCI Image Layout from s and
its target binaries.
### fn WriteTar(img:ImageArchive, path:string) error
WriteTar writes the OCI Image Layout as a single deterministic .tar archive.
### fn WriteDir(img:ImageArchive, dir:string) error
WriteDir writes the OCI Image Layout as a directory tree at dir.
### fn OpenImage(path:string) LoadedImage, error
OpenImage loads and verifies an OCI Image Layout from either a .tar archive
or a directory on disk.
### fn FormatInspect(img:LoadedImage, showLayers:bool, showFiles:bool, asJson:bool) string, error
FormatInspect renders a human-readable or JSON inspection report for img.
### fn ParseBearerChallenge(header:string) BearerChallenge, bool
ParseBearerChallenge parses a WWW-Authenticate: Bearer header value.
### fn ResolveAuth(ref:ImageRef, opts:PushOptions) Authenticator, error
ResolveAuth prepares an Authenticator for ref according to provider rules.
### fn ExchangeBearerToken(auth:Authenticator, ch:BearerChallenge, allowInsecureHTTP:bool) error
ExchangeBearerToken fetches an OAuth2/OCI Bearer token from ch.realm.
Requires https:// unless allowInsecureHTTP is explicitly enabled.
### fn FormatAmzDate(epoch:int64) string, string
FormatAmzDate formats a Unix epoch (UTC) into AWS SigV4 (amzDate, dateStamp).
### fn SignAWSV4(method:string, host:string, canonicalURI:string, canonicalQuery:string, extraHeaders:map:string:string, payload:list:byte, accessKey:string, secretKey:string, sessionToken:string, region:string, service:string, amzDate:string, dateStamp:string) string, map:string:string
SignAWSV4 computes AWS Signature Version 4 headers for a request.
Returns the Authorization header value and the signed header map.
### fn FetchECRBasicAuth(region:string, accessKey:string, secretKey:string, sessionToken:string) string, string, error
FetchECRBasicAuth calls AWS ECR GetAuthorizationToken using pure-Meh SigV4
and returns (username, password) for Basic auth against the ECR registry.
### fn Push(img:oci.LoadedImage, ref:ImageRef, opts:PushOptions) PushResult, error
Push uploads all missing blobs, platform manifests, and (if multi-arch) the
OCI Image Index to the target registry using OCI Distribution Spec v1.1.
### fn ParseRef(raw:string, overrideProvider:string, overrideRegion:string) ImageRef, error
ParseRef parses an OCI image reference such as:
  alpine:3.20
  myuser/myapp:1.0.0
  123456789012.dkr.ecr.eu-west-1.amazonaws.com/myapp:1.0
  europe-west1-docker.pkg.dev/myproj/myrepo/myapp:1.0
  rg.fr-par.scw.cloud/myns/myapp:1.0
  localhost:5000/myapp:dev
### fn HexEncode(data:list:byte) string
HexEncode returns the lowercase hexadecimal representation of data.
### fn Sha256Digest(data:list:byte) string
Sha256Digest returns "sha256:<hex>" for data.
### fn DigestHex(digest:string) string
DigestHex strips the "sha256:" prefix from a digest string.
### fn BuildConfigJsonForOS(osName:string, arch:string, entrypoint:list:string, cmd:list:string, env:list:string, ports:list:string, workdir:string, user:string, labels:map:string:string, layers:list:LayerBlob) list:byte
BuildConfigJsonForOS serialises an OCI Image Config document for osName/arch.
### fn BuildConfigJson(arch:string, entrypoint:list:string, cmd:list:string, env:list:string, ports:list:string, workdir:string, user:string, labels:map:string:string, layers:list:LayerBlob) list:byte
BuildConfigJson serialises a Linux OCI Image Config document.
### fn BuildManifestJson(configDesc:Descriptor, layerDescs:list:Descriptor) list:byte
BuildManifestJson serialises an OCI Image Manifest document.
### fn BuildIndexJson(manifests:list:Descriptor) list:byte
BuildIndexJson serialises an OCI Image Index document.
### fn Unpack(img:LoadedImage, dest:string, arch:string, rawMode:bool) error
Unpack extracts either the raw OCI layout (rawMode == true) or the
reconstructed rootfs for the selected architecture into dest.
## Constants

### const MediaTypeImageIndex:string
### const MediaTypeImageManifest:string
### const MediaTypeImageConfig:string
### const MediaTypeLayerGzip:string
### const AnnotationRefName:string
## Types

### CopyEntry
CopyEntry describes an additional host file, directory, or symlink to copy
into an application layer.
### TargetBinary
TargetBinary pairs a compiled executable on disk with its target platform.
### ImageSpec
ImageSpec configures an OCI Image Layout assembled by BuildImage.
### LoadedLayer
LoadedLayer holds metadata for one layer descriptor inside a manifest.
### LoadedManifest
LoadedManifest holds one parsed platform manifest and its image config.
### LoadedImage
LoadedImage is a parsed OCI Image Layout loaded from a .tar archive or directory.
### PushEvent
PushEvent reports one progress step during Push to an optional callback.
phase is one of "start", "checking", "uploading", "skipped", "pushing",
"complete", "error", or "done".
### PushOptions
PushOptions configures registry authentication, transport, and progress.
### BearerChallenge
BearerChallenge holds parsed WWW-Authenticate: Bearer parameters.
### Authenticator
Authenticator resolves credentials and handles OCI v2 Basic/Bearer auth.
### PushResult
PushResult summarises a completed OCI registry push.
### ImageRef
ImageRef is a parsed OCI registry image reference.
### Platform
Platform identifies the target OS and CPU architecture of a manifest.
### Descriptor
Descriptor is an OCI content-addressable blob descriptor.
### LayerBlob
LayerBlob holds one compressed OCI layer and its uncompressed diff_id.
### ImageArchive
ImageArchive holds the complete in-memory OCI Image Layout ready to write.
