# completion

## Functions

### fn Install(program:string, root:args.Command)
Install adds a `completion` command to root. Running `<program> completion
bash` or `<program> completion zsh` prints the matching script for the
whole command tree.
### fn GenerateBash(program:string, root:args.Command) string
GenerateBash returns a Bash completion script for program that completes
option and command names across root's command tree.
### fn GenerateZsh(program:string, root:args.Command) string
GenerateZsh returns a Zsh completion script for program that completes
option and command names across root's command tree.
### fn OptionNames(opt:args.ArgParser, i:int64) string
optionNames returns the display names of option i, joined with |.
