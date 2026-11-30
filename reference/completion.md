# completion

## Functions

### fn GenerateBash(program:string, root:args.Command) string
GenerateBash returns a standalone Bash completion script for program.
### fn Install(program:string, root:args.Command)
Install adds a `completion` command to root. Running `<program> completion
bash` or `<program> completion zsh` prints the matching script for the
whole command tree.
### fn OptionNames(opt:args.ArgParser, i:int64) string
OptionNames returns the display names of option i, joined with |.
### fn GenerateZsh(program:string, root:args.Command) string
GenerateZsh returns a Zsh completion script to source after compinit.
