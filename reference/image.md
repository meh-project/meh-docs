# image

## Functions

### fn Decode(data:list:byte) image.Image, error
Decode decodes a supported BMP using image.New's default allocation limit.
### fn DecodeLimit(data:list:byte, limit:int64) image.Image, error
DecodeLimit decodes a supported BMP whose owned RGBA8 allocation may not
exceed limit bytes.
### fn DecodeReader(reader:io.Reader) image.Image, error
DecodeReader buffers a supported BMP's encoded input up to io's default
read limit, then decodes it using image.New's default allocation limit.
### fn DecodeReaderLimit(reader:io.Reader, limit:int64) image.Image, error
DecodeReaderLimit buffers at most limit encoded bytes, then decodes with
the same limit for the owned RGBA8 allocation. Use DecodeLimit for byte
slices when only the decoded image limit needs controlling.
### fn DecodeConfig(data:list:byte) image.Config, error
DecodeConfig validates a BMP header and returns its dimensions without
allocating pixels.
### fn DecodeConfigReader(reader:io.Reader) image.Config, error
DecodeConfigReader reads only the BMP file header and supported DIB header,
returning dimensions without allocating or consuming pixels. A forward-only
reader is left immediately after the 40-, 108- or 124-byte DIB header.
### fn Encode(img:image.Image) list:byte, error
Encode encodes img as padded 24-bit BGR when it is opaque, or as canonical
32-bit BMP V4 BGRA bitfields when it contains transparency.
### fn EncodeWriter(writer:io.Writer, img:image.Image) error
EncodeWriter writes the complete BMP encoding of img, handling short
writes from writer.
### fn RectEmpty(rect:Rect) bool
RectEmpty reports whether rect has zero area. Negative dimensions are
invalid rectangles and are not treated as empty.
### fn RectContains(rect:Rect, point:Point) bool
RectContains reports whether point is inside rect's half-open bounds. It
returns false for empty, negative or non-representable rectangles.
### fn New(width:int64, height:int64) Image, error
New creates an owned RGBA8 image using the default 256 MiB allocation cap.
### fn NewLimit(width:int64, height:int64, limit:int64) Image, error
NewLimit creates an owned RGBA8 image whose allocation may not exceed
limit bytes. Zero-sized dimensions are valid and allocate no pixel bytes.
### fn JpegConfig(data:list:byte) image.Config, error
### fn JpegDecode(data:list:byte, limit:int64) image.Image, error
### fn JpegEncode(img:image.Image, quality:int64) list:byte, error
### fn Decode(data:list:byte) image.Image, error
Decode decodes an 8-bit JPEG using image.DefaultLimit.
### fn DecodeLimit(data:list:byte, limit:int64) image.Image, error
DecodeLimit decodes a JPEG while bounding all codec-owned storage and the
resulting RGBA8 image.
### fn DecodeReader(reader:io.Reader) image.Image, error
DecodeReader buffers and decodes a JPEG under the standard reader limit.
### fn DecodeReaderLimit(reader:io.Reader, limit:int64) image.Image, error
DecodeReaderLimit bounds both encoded input and decoded storage.
### fn DecodeConfig(data:list:byte) image.Config, error
DecodeConfig probes JPEG dimensions without allocating pixels.
### fn DecodeConfigReader(reader:io.Reader) image.Config, error
DecodeConfigReader probes a bounded reader and returns its dimensions.
### fn DecodeConfigReaderLimit(reader:io.Reader, limit:int64) image.Config, error
DecodeConfigReaderLimit probes a reader while bounding encoded input.
### fn Encode(img:image.Image) list:byte, error
Encode uses deterministic baseline JPEG output at DefaultQuality. JPEG has
no alpha channel; transparent pixels are composited against white.
### fn EncodeQuality(img:image.Image, quality:int64) list:byte, error
EncodeQuality encodes img with a validated quality from 1 through 100.
### fn EncodeWriter(writer:io.Writer, img:image.Image) error
EncodeWriter writes complete deterministic JPEG output and handles short
writes from writer.
### fn DecodeAnimation(data:list:byte) Animation, error
DecodeAnimation decodes a complete APNG using image.DefaultLimit.
### fn DecodeAnimationLimit(data:list:byte, limit:int64) Animation, error
DecodeAnimationLimit decodes APNG frames with one shared codec budget.
### fn DecodeAnimationReader(reader:io.Reader) Animation, error
DecodeAnimationReader buffers bounded input before decoding an APNG.
### fn DecodeAnimationReaderLimit(reader:io.Reader, limit:int64) Animation, error
DecodeAnimationReaderLimit uses one numeric bound for encoded input and the
animation decode budget.
### fn EncodeAnimation(animation:Animation) list:byte, error
EncodeAnimation encodes composited canvases as canonical APNG frames. A nil
thumbnail makes the first frame the PNG default image; a supplied thumbnail
is emitted as a separate static default image.
### fn EncodeAnimationWriter(writer:io.Writer, animation:Animation) error
EncodeAnimationWriter writes a complete APNG encoding, handling short writes.
### fn Encode(img:image.Image) list:byte, error
Encode encodes img as deterministic, non-interlaced RGBA8 PNG without
ancillary metadata.
### fn EncodeWithMetadata(img:image.Image, metadata:Metadata) list:byte, error
EncodeWithMetadata encodes img as deterministic non-interlaced RGBA8 PNG
with canonical typed metadata and valid safe-to-copy ancillary records.
### fn EncodeWriter(writer:io.Writer, img:image.Image) error
EncodeWriter writes a complete PNG encoding, handling short writes.
### fn EncodeWithMetadataWriter(writer:io.Writer, img:image.Image, metadata:Metadata) error
EncodeWithMetadataWriter writes a PNG with metadata, handling short writes.
### fn NewMetadata() Metadata
NewMetadata creates empty metadata suitable for EncodeWithMetadata.
### fn Decode(data:list:byte) image.Image, error
Decode decodes a PNG default image using image.DefaultLimit as its total
codec allocation budget. For APNG, this is the separate default image or
its first frame; DecodeAnimation returns every composited frame.
### fn DecodeLimit(data:list:byte, limit:int64) image.Image, error
DecodeLimit decodes a PNG while bounding every allocation made by the codec:
compressed aggregation, inflated rows, row scratch storage and owned RGBA8
pixels. The caller-owned input slice is not charged.
### fn DecodeWithMetadata(data:list:byte) Decoded, error
DecodeWithMetadata decodes a PNG default image and semantic metadata using
image.DefaultLimit as one shared codec allocation budget.
### fn DecodeWithMetadataLimit(data:list:byte, limit:int64) Decoded, error
DecodeWithMetadataLimit applies DecodeLimit's shared allocation budget
while retaining typed and raw ancillary metadata.
### fn DecodeReader(reader:io.Reader) image.Image, error
DecodeReader buffers a PNG's encoded input up to io's default read limit,
then decodes it using image.DefaultLimit as the codec allocation budget.
### fn DecodeReaderLimit(reader:io.Reader, limit:int64) image.Image, error
DecodeReaderLimit buffers at most limit encoded bytes and uses the same
numeric limit as the codec allocation budget.
### fn DecodeWithMetadataReader(reader:io.Reader) Decoded, error
DecodeWithMetadataReader buffers bounded input before decoding its default
image and metadata.
### fn DecodeWithMetadataReaderLimit(reader:io.Reader, limit:int64) Decoded, error
DecodeWithMetadataReaderLimit uses one numeric bound for encoded input and
the codec decode budget.
### fn DecodeInfo(data:list:byte) Info, error
DecodeInfo validates a complete PNG container and returns metadata without
inflating pixel data or allocating an owned image.
### fn DecodeInfoLimit(data:list:byte, limit:int64) Info, error
DecodeInfoLimit bounds retained metadata and compressed chunk aggregation.
### fn DecodeInfoReader(reader:io.Reader) Info, error
DecodeInfoReader buffers bounded input before parsing metadata without pixel decoding.
### fn DecodeInfoReaderLimit(reader:io.Reader, limit:int64) Info, error
DecodeInfoReaderLimit uses one numeric bound for encoded input and retained metadata.
### fn DecodeConfig(data:list:byte) image.Config, error
DecodeConfig reads and validates the PNG signature and IHDR only. It does
not inspect palette, metadata or compressed pixel data.
### fn DecodeConfigReader(reader:io.Reader) image.Config, error
DecodeConfigReader consumes only the 33-byte PNG signature and IHDR chunk,
leaving a forward-only reader positioned immediately after the IHDR CRC.
### fn NewSurface(data:list:byte, width:int64, height:int64, stride:int64, format:PixelFormat) Surface, error
NewSurface validates a surface's storage layout and returns its description.
Premultiplied channel values are checked when a surface is read by
FromSurface or CopyFrom, so empty output surfaces remain constructible.
### fn FromSurface(surface:Surface) Image, error
FromSurface creates an owned RGBA8 image from a validated surface using
New's default allocation limit.
### fn Decode(data:list:byte) image.Image, error
Decode rasterises a safe static SVG using image.DefaultLimit.
### fn DecodeLimit(data:list:byte, limit:int64) image.Image, error
DecodeLimit rasterises SVG while bounding the RGBA8 result. The XML input
is also bounded by the same limit.
### fn DecodeReader(reader:io.Reader) image.Image, error
DecodeReader buffers a reader under io's normal input limit.
### fn DecodeReaderLimit(reader:io.Reader, limit:int64) image.Image, error
DecodeReaderLimit bounds both XML input and the decoded image.
### fn DecodeConfig(data:list:byte) image.Config, error
DecodeConfig returns SVG dimensions without rasterising it.
### fn DecodeConfigReader(reader:io.Reader, limit:int64) image.Config, error
DecodeConfigReader probes a bounded reader.
### fn WebpInfo(data:list:byte) Info, error
### fn WebpDecode(data:list:byte, limit:int64) image.Image, error
### fn WebpAnimation(data:list:byte, limit:int64) Animation, error
### fn WebpEncode(img:image.Image, quality:float64, lossless:bool) list:byte, error
### fn NewOptions() Options
NewOptions returns validated-default WebP encoding options.
### fn Decode(data:list:byte) image.Image, error
Decode decodes a still WebP using image.DefaultLimit.
### fn DecodeLimit(data:list:byte, limit:int64) image.Image, error
DecodeLimit decodes a still WebP with a bounded RGBA8 allocation.
### fn DecodeReader(reader:io.Reader) image.Image, error
DecodeReader buffers and decodes a still WebP.
### fn DecodeReaderLimit(reader:io.Reader, limit:int64) image.Image, error
DecodeReaderLimit bounds encoded input and decoded pixels.
### fn DecodeConfig(data:list:byte) image.Config, error
DecodeConfig probes WebP dimensions and animation state.
### fn DecodeConfigReader(reader:io.Reader) image.Config, error
DecodeConfigReader probes a bounded reader.
### fn DecodeConfigReaderLimit(reader:io.Reader, limit:int64) image.Config, error
DecodeConfigReaderLimit probes a reader while bounding encoded input.
### fn DecodeInfo(data:list:byte) Info, error
DecodeInfo returns container dimensions and animation metadata.
### fn DecodeAnimation(data:list:byte) Animation, error
DecodeAnimation decodes every animation frame using image.DefaultLimit.
### fn DecodeAnimationLimit(data:list:byte, limit:int64) Animation, error
DecodeAnimationLimit decodes every frame under one shared allocation cap.
### fn Encode(img:image.Image) list:byte, error
Encode encodes a deterministic still WebP with DefaultQuality.
### fn EncodeQuality(img:image.Image, quality:float64) list:byte, error
EncodeQuality encodes a deterministic still WebP with quality in [0,100].
### fn EncodeLossless(img:image.Image) list:byte, error
EncodeLossless encodes a still WebP without loss of RGBA samples.
### fn EncodeWithOptions(img:image.Image, options:Options) list:byte, error
EncodeWithOptions validates options and emits deterministic still WebP.
### fn EncodeWriter(writer:io.Writer, img:image.Image) error
EncodeWriter writes a complete WebP encoding and handles short writes.
## Methods

### Width(Image) int64
Width returns the image width in pixels.
### Height(Image) int64
Height returns the image height in pixels.
### Stride(Image) int64
Stride returns the owned RGBA8 row stride in bytes.
### At(Image, x:int64, y:int64) RGBA, error
At returns the straight-alpha colour at x, y.
### Set(Image, x:int64, y:int64, colour:RGBA) error
Set writes one straight-alpha colour at x, y.
### Pixels(Image) list:byte
Pixels returns a mutable view of the complete owned RGBA8 buffer.
### Row(Image, y:int64) list:byte, error
Row returns a mutable view of one owned RGBA8 row.
### Clone(Image) Image
Clone returns an independent copy of the image.
### CopyRect(Image, source:Image, sourceX:int64, sourceY:int64, destinationX:int64, destinationY:int64, width:int64, height:int64) error
CopyRect copies a rectangle from source into this image with memmove
semantics for overlapping regions.
### CopyRectAt(Image, source:Image, sourceRect:Rect, destination:Point) error
CopyRectAt copies sourceRect from source to destination with memmove
semantics for overlapping regions. Source and destination bounds are
half-open, and a valid empty rectangle is a no-op.
### CopyFrom(Image, surface:Surface) error
CopyFrom replaces the image pixels with a checked conversion from a
surface having exactly the image dimensions.
### CopyTo(Image, surface:Surface) error
CopyTo replaces a checked surface with the image pixels converted to its
format. The surface dimensions must exactly match the image dimensions.
## Constants

### const DefaultLimit:int64
DefaultLimit is the maximum owned RGBA8 allocation used by New.
Codecs use the same value as their default total decode budget.
### const DefaultQuality:int64
DefaultQuality is the deterministic JPEG quality used by Encode.
### const DefaultQuality:float64
DefaultQuality is the deterministic WebP quality accepted by Encode.
## Types

### RGBA
RGBA is one straight-alpha red, green, blue and alpha colour.
### Point
Point identifies one image coordinate.
### Rect
Rect identifies a top-left-origin, half-open rectangle. Width and height
must be non-negative; an empty rectangle has either dimension equal to zero.
### Config
Config describes image dimensions before pixel allocation. Codecs return it
from DecodeConfig so applications can choose an allocation limit first.
### Image
Image owns tightly packed, row-major, top-left-origin RGBA8 pixels with
straight alpha. New and NewLimit are the only allocation constructors; a
zero width or height is valid and owns no pixel bytes.
### Chromaticity
Chromaticity stores PNG cHRM coordinates in their exact 1/100000 units.
### ColourMetadata
ColourMetadata stores PNG colour declarations without transforming pixels.
A nil chromaticity, zero gamma, negative sRGBIntent and empty ICCProfile
respectively mean that the related declaration is absent.
### PhysicalMetadata
PhysicalMetadata stores pHYs pixels-per-unit values. unit is zero for an
unspecified unit and one for metres.
### ModifiedTime
ModifiedTime stores a validated PNG tIME timestamp.
### Text
Text is one normalised PNG text entry. text and translatedKeyword are UTF-8;
keyword remains the PNG Latin-1 keyword represented as a Meh string.
### AncillaryChunk
AncillaryChunk is one unmodelled ancillary record. afterData keeps its legal
source phase; only safe-to-copy records are emitted by EncodeWithMetadata.
### Metadata
Metadata is the semantic PNG metadata model. Colour metadata is descriptive
only: Image pixels remain in the PNG file's sample space after conversion to
RGBA8. Unmodelled ancillary records remain available for inspection.
### Decoded
Decoded is an image together with its PNG metadata.
### Info
Info describes a PNG container without allocating decoded pixel storage.
### Frame
Frame is one fully composited APNG canvas with an exact display delay.
### Animation
Animation contains every composited APNG display frame. thumbnail is nil
when the default PNG image is also the first animation frame; otherwise it
holds the separate default image.
### PixelFormat
PixelFormat identifies the byte layout of a caller-owned surface. RGBA8 and
BGRA8 store straight alpha; the Premultiplied variants store channels no
greater than alpha.
### Surface
Surface describes caller-owned pixel storage. Its explicit dimensions,
stride and PixelFormat make it the boundary for codecs and foreign graphics
APIs. Stride is the byte distance between adjacent row starts and may
include padding. Public consumers validate a surface before accessing it.
### Options
Options controls deterministic still-WebP encoding.
### Frame
Frame is one fully decoded WebP animation frame.
### Animation
Animation contains decoded frames and the WebP loop count.
### Info
Info describes a WebP container without retaining decoded pixels.
