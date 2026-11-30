# jpeg

## Functions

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
## Constants

### const DefaultQuality:int64
DefaultQuality is the deterministic JPEG quality used by Encode.
