#!/usr/bin/env bash
#
# Run a MATLAB script headless from the terminal and report its exit code
# (0 on success, 1 if the script throws an error).
#
# Usage: ./run_script_from_cmd.sh [path/to/script.m]
#   With no argument, runs ~/Dev/thermistor/matlab/display_text.m as a test.
#
# Expects MATLAB R2023b at /Applications/MATLAB_R2023b.app; edit the path
# below for other versions.

if [[ "$#" -eq 0 ]]; then
    FULL_PATH=\'~/Dev/thermistor/matlab/display_text.m\'
else
    FULL_PATH=\'$1\'
fi

echo "Running MATLAB script: ${FULL_PATH}"

/Applications/MATLAB_R2023b.app/bin/matlab -nodisplay -nojvm -nosplash -nodesktop -r \
"try, run("${FULL_PATH}"), catch, exit(1), end, exit(0);"

echo "matlab exit code: $?"