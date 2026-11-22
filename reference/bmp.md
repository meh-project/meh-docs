# bmp

## Functions

### fn Encode(img:image.Image) list:byte, error
Encode encodes img as padded 24-bit BGR when it is opaque, or as canonical
32-bit BMP V4 BGRA bitfields when it contains transparency.
### fn EncodeWriter(writer:io.Writer, img:image.Image) error
EncodeWriter writes the complete BMP encoding of img, handling short
writes from writer.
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
