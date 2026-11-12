# shell

## Functions

### fn ExpandVars(value:string) string, error
ExpandVars substitutes $NAME and ${NAME} from the process environment.
Missing variables expand to empty; malformed braced names return an error.
It deliberately does not perform command, arithmetic or positional expansion.
