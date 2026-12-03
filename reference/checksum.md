# checksum

## Functions

### fn CalcCRC32(data:list:byte) uint32
CalcCRC32 returns the reflected ISO-HDLC/ZIP CRC-32 of data.
The checksum starts at all ones and is complemented before it is returned.
### fn CalcCRC32Range(data:list:byte, start:int64, count:int64) uint32
CalcCRC32Range returns the reflected ISO-HDLC/ZIP CRC-32 of data[start:start+count].
### fn CalcCRC32Update(data:list:byte, start:int64, count:int64, crc:uint32) uint32
CalcCRC32Update updates a running reflected ISO-HDLC/ZIP CRC-32 (pre-complemented)
over data[start:start+count].
### fn CalcCRC32C(data:list:byte) uint32
CalcCRC32C returns the reflected Castagnoli CRC-32C of data.
The checksum starts at all ones and is complemented before it is returned.
