# CS 310: Week 2 - File System Explorer

By Andrew Fynaardt

## How do you accept command-line arguments?

To accept command-line arguments with bash you can use either positional or optional arguments. Positional arguments are required and the 0th arg is the command name stored in $0, the first arg is stored in $1, second in $2, etc. Optional arguments are put after -x flags. To use them in the script you use the getopts program and use cases to perform the action needed if the flag is given.  
ex: command_name arg1 arg2 -a opta -b -c optc  
$0 = command_name $1 = arg1, $2 = arg2
use getops "a:bc:" to get those args and options.

## What other programs did you use to complete this assignment?

The other programs my script uses to run are `file`, `du`, and `find`  
`find` was used to get information about files inside a directory.  
`du`, the diskutility was used to get the filesizes.  
`file` was used to find the file types.
