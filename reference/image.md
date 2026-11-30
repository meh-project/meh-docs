# image

## Functions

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
### fn NewSurface(data:list:byte, width:int64, height:int64, stride:int64, format:PixelFormat) Surface, error
NewSurface validates a surface's storage layout and returns its description.
Premultiplied channel values are checked when a surface is read by
FromSurface or CopyFrom, so empty output surfaces remain constructible.
### fn FromSurface(surface:Surface) Image, error
FromSurface creates an owned RGBA8 image from a validated surface using
New's default allocation limit.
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
### PixelFormat
PixelFormat identifies the byte layout of a caller-owned surface. RGBA8 and
BGRA8 store straight alpha; the Premultiplied variants store channels no
greater than alpha.
### Surface
Surface describes caller-owned pixel storage. Its explicit dimensions,
stride and PixelFormat make it the boundary for codecs and foreign graphics
APIs. Stride is the byte distance between adjacent row starts and may
include padding. Public consumers validate a surface before accessing it.
