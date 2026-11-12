# webp

## Functions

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
### fn WebpInfo(data:list:byte) Info, error
### fn WebpDecode(data:list:byte, limit:int64) image.Image, error
### fn WebpAnimation(data:list:byte, limit:int64) Animation, error
### fn WebpEncode(img:image.Image, quality:float64, lossless:bool) list:byte, error
## Constants

### const DefaultQuality:float64
DefaultQuality is the deterministic WebP quality accepted by Encode.
## Types

### Options
Options controls deterministic still-WebP encoding.
### Frame
Frame is one fully decoded WebP animation frame.
### Animation
Animation contains decoded frames and the WebP loop count.
### Info
Info describes a WebP container without retaining decoded pixels.
