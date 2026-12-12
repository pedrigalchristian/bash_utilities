#!/usr/bin/env bash

if [[ "$#" -eq 0 ]]; then
    FULL_PATH=\'~/Dev/thermistor/matlab/display_text.m\'
else
    FULL_PATH=\'$1\'
fi

echo "Running MATLAB script: ${FULL_PATH}"

/Applications/MATLAB_R2023b.app/bin/matlab -nodisplay -nojvm -nosplash -nodesktop -r \
"try, run("${FULL_PATH}"), catch, exit(1), end, exit(0);"

echo "matlab exit code: $?"