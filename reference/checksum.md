# checksum

## Functions

### fn CalcCRC32(data:list:byte) uint32
CalcCRC32 returns the reflected ISO-HDLC/ZIP CRC-32 of data.
The checksum starts at all ones and is complemented before it is returned.
### fn CalcCRC32C(data:list:byte) uint32
CalcCRC32C returns the reflected Castagnoli CRC-32C of data.
The checksum starts at all ones and is complemented before it is returned.
