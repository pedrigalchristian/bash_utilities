# utilities

Small personal scripts for everyday macOS chores and development tasks.

| Script | What it does |
|---|---|
| `add_tags_by_file_type/add_tags_by_filetype.sh` | Find folders that contain a file type (MATLAB, Python, C++, Bash, STL) and add a matching Finder tag to each |
| `delete_movies_on_desktop/remove_movies_from_desktop.sh` | Delete every `.mov` on the Desktop |
| `delete_movies_on_desktop/remove_recent_file_from_desktop.sh` | Delete only the newest `.mov` on the Desktop |
| `run_matlab_cmdl/run_script_from_cmd.sh` | Run a MATLAB script headless and print its exit code |

The two Desktop scripts delete files permanently (they do not use the
Trash).

## Usage

```bash
# List folders under ~/Dev with Python files (dry run), then tag them
./add_tags_by_file_type/add_tags_by_filetype.sh -t Python -f ~/Dev -m 4
./add_tags_by_file_type/add_tags_by_filetype.sh -t Python -f ~/Dev -m 4 -a

# Run a MATLAB script without the desktop
./run_matlab_cmdl/run_script_from_cmd.sh ~/path/to/script.m
```

`add_tags_by_filetype.sh` options:

| Flag | Meaning |
|---|---|
| `-t <tag>` | File type and tag name (required): `MATLAB`, `Python`, `Cpp`, `Bash`, `STL` |
| `-f <path>` | Folder to search (defaults to a hard-coded documents folder) |
| `-m <depth>` | Maximum search depth (default 10) |
| `-a` | Actually add the tags (asks first); without it, only lists folders |
| `-l` | List the supported tags |
| `-d` | Print debug values |

## Requirements

- macOS
- For tagging: bash 4 or newer and the `tag` tool
  (`brew install bash tag`)
- For the MATLAB runner: MATLAB R2023b (edit the path in the script for
  other versions)

## Related

Part of `~/Dev/utilities/`, next to `matlab_utilities/`. The third-party
CAD models that used to sit in this folder are now in
`~/Dev/sandbox/cad/cad-external/`, and the pseudospectral example is a
submodule of `matlab_utilities`.

## Author

Christian Pedrigal
