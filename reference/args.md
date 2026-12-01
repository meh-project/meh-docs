# args

## Functions

### fn RunApp(root:Command, args:list:string) error
runApp parses args against the root command, descends through nested
commands, and runs the leaf handler. -h/--help at any level and the
auto-registered `help` / `help <path>` command print the relevant help.
Returns an error describing the first failure; help never fails.
### fn RunAppWithBoundary(root:Command, args:list:string, boundary:list:int64) error
RunAppWithBoundary also reports the selected command's option terminator.
A nonempty boundary receives the preceding positional count in element 0.
## Types

### Kind
The kind of an option: flag is boolean, the rest carry a value.
### ArgParser
ArgParser parses command-line arguments against declared options,
positionals and commands. Options, positionals and commands are stored in
declaration order for help output, and name lookups go through maps.
### Command
Command is one subcommand with its options, arguments and help text.
### HelpRow
