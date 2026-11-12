# png

## Functions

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
## Types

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
