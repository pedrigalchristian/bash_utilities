#!/usr/bin/env bash
#
#  Adds tags to folders that contain a specific file type.
#
#  Finds every folder (up to -m levels deep) under -f that contains a file of
#  the type named by -t (MATLAB, Python, Cpp, Bash, STL), lists them, and with
#  -a adds that name as a macOS Finder tag to each folder after confirming.
#
#  Requires: bash 4+ (associative arrays; `brew install bash`) and the `tag`
#  command-line tool (`brew install tag`).
#
#  Example: ./add_tags_by_filetype.sh -t Python -f ~/Dev -m 4 -a
#
#  Author: Christian Pedrigal
#  Date: 3/28/2024
#  Version: v0.0.1

# Global Vars
DEBUG=0
ADD=0
depth=10

# Functions
# Print usage and exit.
display_help() {
    echo -e "add_tags_by_filetype.sh -t <TAG> [-f <FILE_PATH>] [-d|l|a|h]"
    echo -e "[-t] <tag> (Mandatory)"
    echo -e "[-m] <number of depth> Specify max depth"
    echo -e "[-f] <file path>"
    echo -e "[-d] Debug Flag"
    echo -e "[-l] List possible tags"
    echo -e "[-a] Adds tags to directories containing files of types"
    echo -e "[-h] Show help"
    exit 0;
}

# Ask for confirmation before tagging; exit unless the answer is "y".
prompt_user_first() {

    echo
    read -p "Are you sure to continue? Using ${tag} [y/n] " response
    if [[ $response != "y" ]]; then
        echo "Exiting..."; exit;
    fi
}

# Default flags
declare file="/Users/banditgawd/Documents/Documents-Christian-Macbook-Pro/Formal-Education/SCU-Public"

# Dictionary of file types to Tags
declare -A file_extension_map=(
    ["MATLAB"]=".*\.m$"
    ["Python"]=".*\.py$"
    ["Cpp"]=".*\.cp*$"
    ["Bash"]=".*\.sh$"
    ["STL"]=".*\.stl$"
)

# Accept User Input
while getopts :t:m:f:hdal option; do

    case $option in
        t)  declare tag=$OPTARG;
            ;;
        f)  file=$OPTARG;
            ;;
        h) display_help
            ;;
        d) DEBUG=1
            ;;
        a) ADD=1
            ;;
        l) echo "${!file_extension_map[@]}"
            ;;
        m) depth=$OPTARG
            ;;
        ?) echo "I don't know what this is?"
    esac
done
if [[ -z $tag ]]; then echo "ERROR: Script requires -t <tag> flag"; exit 1; fi;

if [[ $DEBUG -eq 1 ]]; then echo $DEBUG; fi;
if [[ $DEBUG -eq 1 ]]; then echo $file; fi;
if [[ $DEBUG -eq 1 ]]; then echo "${file_extension_map[$tag]}"; fi;
if [[ $DEBUG -eq 1 ]]; then echo "${tag}"; fi;
if [[ $DEBUG -eq 1 ]]; then echo $ADD; fi;

# Show all directoriers
find $file -maxdepth $depth -regex  "${file_extension_map[$tag]}" -exec bash -c 'dirname $1 ' _ {} \; | sort -u


# Get list of directories
list="$(find $file -maxdepth $depth -regex  "${file_extension_map[$tag]}" -exec bash -c 'dirname $1 ' _ {} \; | sort -u)"

# Since each file is its own line, we need to workaround by using a for loop to work on each line
if [[ ADD -eq 1 ]]; then

    prompt_user_first

    while IFS= read -r line; do

        tag -a "$tag" "$line"

    done <<< "$list"

    echo "Added ${tag} tags!" 
fi
