# io

## Functions

### fn Discard() DiscardWriter
Discard returns a Writer that accepts every byte without retaining it.
### fn ReadAll(r:Reader) string, error
ReadAll consumes r until EOF using DefaultReadAllLimit. A zero-length read
is EOF under the Reader contract.
### fn ReadAllBytes(r:Reader) list:byte, error
ReadAllBytes consumes r until EOF using DefaultReadAllLimit, retaining the
result as bytes so callers do not need a whole-result string conversion.
### fn ReadAmount(r:Reader, amount:int64) string, error
ReadAmount consumes r until EOF, accepting at most amount bytes. A
negative limit or a response exceeding the limit returns the data read so
far and an error.
### fn ReadAmountBytes(r:Reader, amount:int64) list:byte, error
ReadAmountBytes consumes r until EOF, accepting at most amount bytes and
retaining the result as bytes. A negative limit or a response exceeding the
limit returns the data read so far and an error.
### fn Copy(dst:Writer, src:Reader) int64, error
Copy copies from src to dst until EOF, handling short writes and reporting
the number of bytes successfully written.
## Constants

### const DefaultReadAllLimit:int64
DefaultReadAllLimit bounds ReadAll calls that do not provide an explicit
limit. It prevents an accidentally unbounded network response from being
accumulated in memory.
## Types

### Reader
Reader reads bytes into buf and returns the number of bytes read. Existing
os readers also trim buf; consumers use the returned count for adapters
that retain the backing length. A positive count remains valid when an
error is returned with it; consumers process those bytes before the error.
### Writer
Writer writes the bytes in buf and reports the number written, including
bytes successfully written before a returned error.
### DiscardWriter
DiscardWriter accepts every byte written to it.
### Closer
Closer releases a held resource.
### ReadCloser
ReadCloser combines Reader and Closer.
### WriteCloser
WriteCloser combines Writer and Closer.
### BufferedReader
BufferedReader provides buffered byte, string and line reads over any
Reader. It is a helper rather than an operating-system primitive, so it
belongs in io and can be shared by files, sockets, TLS and HTTP.
