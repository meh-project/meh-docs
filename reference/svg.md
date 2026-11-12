# svg

## Functions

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
