# CS 310: Week 2 - File System Explorer
# Andrew Fynaardt
# Script takes in a directory path and lists all files/dirs in the given directory.
# Usage: ./file_explorer.sh /path/to/dir

# dir is the first argument
dir="$1"

# if dir is not given, show how to use the script and exit
if [[ -z "$dir" ]]; then
  echo "Usage: ./file_explorer.sh /path/to/directory"
  exit 1
fi

# if dir is not a directory, show error and exit
if [[ ! -d "$dir" ]]; then
  echo "Error: $dir is not a directory"
  echo "Usage: ./file_explorer.sh /path/to/directory"
  exit 1
fi

# width of given dir + 30 to use for formatting in the printf statement later
width=$((${#dir} + 20))

# Loop through items in the directory using find instead of ls because find is more useful in scripts
# -mindepth 1 and -maxdepth 1 finds only items in the given directory and not in subdirectories or the directory itself
find "$dir" -mindepth 1 -maxdepth 1 | while read -r item; do
  # Check if item is a directory or a file and record the type
  if [[ -d "$item" ]]; then
    type="dir"
    padding=" "
  elif [[ -f "$item" ]]; then
    type="file"
    padding=""
  fi

  # use diskutility (du) to get the size of the item
  # -s gives summary (total size), -h gives human readable format
  # f1 of du is the size and f2 is the file path, record the size only
  size=$(du -sh "$item" | cut -f1)

  # --mime-type says to output the mime type and -b says to not output the filename
  mimetype=$(file --mime-type -b "$item")

  # use printf to format the output and echo it
  printf "%-*s [%s]%s %8s %s\n" "$width" "$item" "$type" "$padding" "$size" "$mimetype"
done