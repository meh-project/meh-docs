# markdown

## Functions

### fn Headings(markdown:string) list:Heading
Headings extracts ATX headings and gives duplicate anchors a numeric suffix.
### fn CheckAnchors(markdown:string) list:string
CheckAnchors reports duplicate generated heading anchors.
### fn CodeBlocks(markdown:string, language:string) list:string
CodeBlocks extracts fenced code block bodies. An empty language matches all.
### fn RewriteCodeBlocks(markdown:string, language:string, replacements:list:string) string
RewriteCodeBlocks replaces matching fenced block bodies in document order.
### fn RenameLinks(markdown:string, oldPath:string, newPath:string) string
RenameLinks renames an exact Markdown destination.
### fn CheckLinks(markdown:string, targets:list:string) list:string
CheckLinks reports unresolved relative links using the supplied known paths.
Fragment links and web URLs are intentionally left to CheckAnchors or callers.
## Types

### Heading
Heading is a Markdown ATX heading and its generated fragment anchor.
