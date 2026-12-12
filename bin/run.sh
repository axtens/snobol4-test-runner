#!/usr/bin/env sh

# Synopsis:
# Run the test runner on a solution.

# Arguments:
# $1: exercise slug
# $2: path to solution folder
# $3: path to output directory

# Environment:
# SNOBOL4: the command that runs CSNOBOL4 (default: snobol4). Locally, for example:
#   SNOBOL4="/home/csnobol4/snobol4 -I/usr/local/share/snobol4"

# Output:
# Writes the test results to a results.json file in the passed-in output directory.
# The test results are formatted according to the specifications at https://github.com/exercism/docs/blob/main/building/tooling/test-runners/interface.md

# Example:
# ./bin/run.sh two-fer path/to/solution/folder/ path/to/output/directory/

# If any required arguments is missing, print the usage and exit
if [ -z "$1" ] || [ -z "$2" ] || [ -z "$3" ]; then
    echo "usage: ./bin/run.sh exercise-slug path/to/solution/folder/ path/to/output/directory/"
    exit 1
fi

slug="$1"
mkdir -p "${3%/}"
solution_dir=$(realpath "${2%/}")
output_dir=$(realpath "${3%/}")
results_file="${output_dir}/results.json"
runner_dir=$(dirname "$(realpath "$0")")/..

rm -f "${results_file}"

echo "${slug}: testing..."

# The runner is a SNOBOL4 program, bin/run.sno. It runs the tests and writes results.json itself.
# -P and -S: the stacks that its whole-file pattern matches need.
# -I: the runner's root, where an -INCLUDE 'bin/json.inc' is found.
# shellcheck disable=SC2086
${SNOBOL4:-snobol4} -b -P 4m -S 4m -I "${runner_dir}" "${runner_dir}/bin/run.sno" \
    "${slug}" "${solution_dir}" "${output_dir}"

# The runner must always leave a results.json, even when run.sno itself failed.
if [ ! -s "${results_file}" ]; then
    printf '{\n  "version": 2,\n  "status": "error",\n  "message": "The test runner failed. Please report this on the Exercism forum."\n}\n' \
        > "${results_file}"
fi

echo "${slug}: done"
exit 0
