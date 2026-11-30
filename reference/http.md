# http

## Functions

### fn Get(url:string) string, error
Get fetches url and returns the response body as a string.
### fn GetWithStore(url:string, store:crypto.TrustStore) string, error
getWithStore fetches an HTTPS URL using an explicit certificate trust store.
Plain HTTP URLs ignore the store. The default get function remains backed by
the bundled roots for source compatibility.
### fn Do(req:Request) Response, error
Do sends an HTTP request and returns the full response.
### fn RequestWithStore(req:Request, store:crypto.TrustStore) Response, error
requestWithStore sends a request using an explicit certificate trust store
for HTTPS. It preserves the request API and redirect behaviour of request.
### fn RequestStream(req:Request) Response, error
RequestStream returns headers immediately and exposes the response body as
an io.ReadCloser. Unlike request(), it never buffers the response body or
applies httpMaxResponseBody; callers can stream large responses safely. It
honours http_proxy, https_proxy and all_proxy (and their uppercase forms),
plus no_proxy/NO_PROXY. HTTP proxies use absolute-form requests; HTTPS
uses CONNECT through an HTTP proxy.
### fn RequestStreamWithStore(req:Request, store:crypto.TrustStore) Response, error
RequestStreamWithStore is RequestStream with an explicit HTTPS trust store.
### fn GetStream(url:string) Response, error
GetStream sends a GET request and returns its streaming response body.
### fn GetStreamWithStore(url:string, store:crypto.TrustStore) Response, error
GetStreamWithStore sends a GET request with an explicit HTTPS trust store.
### fn CheckRedirectScheme(originScheme:string, targetURL:string) error
### fn HTTP2ReadFrame(conn:Connection) Http2Frame, error
HTTP2ReadFrame provides a standard-library operation.
### fn HTTP2WriteFrame(conn:Connection, frame:Http2Frame) error
HTTP2WriteFrame provides a standard-library operation.
### fn HTTP2DoRequest(conn:Connection, req:Request, host:string, path:string, secure:bool) Response, error
HTTP2DoRequest provides a standard-library operation.
### fn HTTP2ServeConnection(conn:Connection, handler:fn:ResponseWriter;Request>error)
HTTP2ServeConnection provides a standard-library operation.
### fn HTTP2EncodeHeaders(headers:list:HttpHeader) list:byte, error
HTTP2EncodeHeaders encodes validated fields or returns an error.
### fn HTTP2DecodeHeaders(data:list:byte) list:HttpHeader, error
HTTP2DecodeHeaders decodes a bounded HPACK block and validates its fields.
Dynamic references remain unsupported; the advertised table capacity is zero.
### fn NewReverseProxyHandler(upstream:string) ReverseProxyHandler
NewReverseProxyHandler provides a standard-library operation.
### fn ServeConnection(conn:Connection, handler:fn:ResponseWriter;Request>error)
ServeConnection serves HTTP/1.1 requests on an accepted connection until it
closes or request framing requires closure. It runs synchronously and owns
the connection. Applications may obtain the direct peer address, configure
deadlines and enforce connection limits before handing the stream to HTTP.
### fn Serve(listener:net.Listener, handler:fn:ResponseWriter;Request>error) error
Serve accepts HTTP/1.1 connections from listener and dispatches each
request to handler. Connections are processed concurrently with Meh
coroutines and remain alive when request/response framing permits it.
### fn ListenAndServe(host:string, port:int64, handler:fn:ResponseWriter;Request>error) error
ListenAndServe is the plain-TCP server convenience wrapper. Use
tls.ListenTLS with ServeTLS to serve HTTPS.
### fn ServeTLS(listener:tls.TlsListener, handler:fn:ResponseWriter;Request>error) error
ServeTLS serves HTTP/1.1 or HTTP/2, selected by ALPN, over a TLS listener.
Plain HTTP serving remains available through Serve and ListenAndServe.
### fn ParseQuery(text:string) QueryValues, error
ParseQuery decodes a query string and preserves repeated keys.
### fn ParseURL(text:string) URL, error
ParseURL parses an absolute HTTP URL or origin-form request target.
Raw ASCII controls, spaces and DEL are rejected; percent escapes remain intact.
Bracketed hosts require IPv6; userinfo is unsupported. Explicit ports contain
decimal digits and must be in 1..65535. Percent escapes require two hex digits.
The supported http and https scheme names are ASCII case-insensitive.
## Methods

### Header(ResponseWriter, name:string, value:string)
Header sets a response header before the response is committed.
### WriteHeader(ResponseWriter, status:int64) error
WriteHeader commits the response status and headers.
### Write(ResponseWriter, buf:list:byte) int64, error
Write writes response bytes.
### WriteString(ResponseWriter, value:string) int64, error
WriteString writes a response string.
### SetHeader(Request, name:string, value:string)
SetHeader replaces a request header, preserving its wire-order position.
### Header(Http2ResponseWriter, name:string, value:string)
Header provides a standard-library operation.
### WriteHeader(Http2ResponseWriter, status:int64) error
WriteHeader provides a standard-library operation.
### Write(Http2ResponseWriter, buf:list:byte) int64, error
Write provides a standard-library operation.
### WriteString(Http2ResponseWriter, value:string) int64, error
WriteString provides a standard-library operation.
### ServeHTTP(ReverseProxyHandler, writer:ResponseWriter, incoming:Request) error
ServeHTTP provides a standard-library operation.
### Get(RouteMatch, name:string) string
Get returns a named capture, or an empty string.
### Has(RouteMatch, name:string) bool
Has reports whether a named capture was present.
### Handle(Router, method:string, pattern:string, handler:fn:ResponseWriter;Request>error) error
Handle registers a method and exact-segment pattern.
### ServeHTTP(Router, writer:ResponseWriter, request:Request) error
ServeHTTP dispatches a request or writes a 404/405 response.
### Header(ServerWriter, name:string, value:string)
Header sets a response header before the response is committed.
### WriteHeader(ServerWriter, status:int64) error
WriteHeader commits the response status and headers.
### Write(ServerWriter, buf:list:byte) int64, error
Write writes response bytes using the selected response framing.
### WriteString(ServerWriter, value:string) int64, error
WriteString writes a response string using the selected response framing.
### Get(QueryValues, key:string) string
Get returns the first value for key, or an empty string.
### All(QueryValues, key:string) list:string
All returns every value for key in wire order.
### Has(QueryValues, key:string) bool
Has reports whether key was present, including an empty value.
## Constants

### const HTTP2FrameData:int64
HTTP2FrameData identifies a standard-library constant.
### const HTTP2FrameHeaders:int64
HTTP2FrameHeaders identifies a standard-library constant.
### const HTTP2FrameSettings:int64
HTTP2FrameSettings identifies a standard-library constant.
### const HTTP2FrameContinuation:int64
HTTP2FrameContinuation identifies a standard-library constant.
### const HTTP2FlagEndStream:int64
HTTP2FlagEndStream identifies a standard-library constant.
### const HTTP2FlagEndHeaders:int64
HTTP2FlagEndHeaders identifies a standard-library constant.
### const HTTP2FlagAck:int64
HTTP2FlagAck identifies a standard-library constant.
### const HTTP2MaxFrameSize:int64
HTTP2MaxFrameSize identifies a standard-library constant.
### const HTTP2MaxHeaderBlock:int64
HTTP2MaxHeaderBlock identifies a standard-library constant.
## Types

### Connection
Connection is the socket surface the http module needs; net.Conn and
tls.SecureConn both satisfy it.
### ResponseWriter
ResponseWriter is the server-side response surface. Headers must be set
before WriteHeader or the first body write.
### ConnHolder
ConnHolder carries a Connection through function returns, which Meh's
codegen cannot yet do for an interface value directly.
### HttpHeader
HttpHeader is one case-insensitive HTTP header name and value pair.
### Response
Response is the parsed result of a request.
### Request
Request describes an HTTP request.
### Http2Frame
Http2Frame describes a standard-library data type.
### Http2ResponseWriter
Http2ResponseWriter describes a standard-library data type.
### Http2SendWindow
The synchronous client and server each process one stream at a time.
Connection credit persists across streams. A new stream inherits the
most recent SETTINGS_INITIAL_WINDOW_SIZE from its peer.
### HttpReader
HttpReader describes a standard-library data type.
### HttpBody
HttpBody turns the response framing into a file-like reader. It owns the
connection and closes it on close or deinitialization.
### HttpMemoryBody
HttpMemoryBody exposes an already-framed request body through the same
os.ReadCloser interface as a streaming response body.
### ReverseProxyHandler
NewReverseProxyHandler returns an HTTP handler that forwards requests to a
configured HTTP upstream. Hop-by-hop headers are not copied across the
boundary. Upstream failures are reported as 502 responses.
### RouteParam
RouteParam describes a standard-library data type.
### RouteMatch
RouteMatch is the result of matching a path pattern against a URL or
origin-form request target.
### Route
Route is one method and exact-segment handler registration.
### Router
Router dispatches requests by explicit method and exact path pattern.
### ServerWriter
ServerWriter implements ResponseWriter over one HTTP connection.
### HttpProxy
HttpProxy is the resolved HTTP proxy for one request. It is intentionally
private: proxy selection comes from the conventional environment variables.
### URL
URL describes a standard-library data type.
### QueryPair
QueryPair is one decoded query key and value.
### QueryValues
QueryValues preserves repeated decoded query values.
