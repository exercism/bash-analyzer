#!/usr/bin/env bash

# Call out to shellcheck for common mistakes and advice

set -e

analyze() {
    local in_dir=$1 out_dir=$2 solution_file=$3
    local opts=(
        "--shell=bash"
        "--external-sources"
        "--check-sourced"
        "--norc"
        "--format=json1"
    )
    (
        cd "$in_dir" > /dev/null || exit 1
        shellcheck "${opts[@]}" "$solution_file"
    ) \
    | tee "$out_dir/analysis.out" \
    | ruby bin/process-shellcheck-output.rb \
    | tee "$out_dir/analysis.json"
}

analyze "$@"
