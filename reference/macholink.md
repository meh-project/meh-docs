# macholink

## Mach-O frame aggregation

`MachOFrames` contains the selected `object.MachOImageSection`, its
`EHFrameRecord` list and a map from record offsets to resolved function
addresses.

`DecodeMachOFrames(data:list:byte, image:object.MachOImage) MachOFrames, error`
validates the image's frame sections, decodes CIE/FDE records and resolves
function addresses. It rejects duplicate or zero-fill frame sections,
overflowing function ranges and compact-unwind hints that do not point to an
FDE boundary. It performs no printing; inspection tools own output fields.
