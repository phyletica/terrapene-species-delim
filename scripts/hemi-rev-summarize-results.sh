#!/bin/bash

set -euo pipefail
shopt -s nullglob

xml_prefix="hemi-rev"
burnin=10           # Percent, per run
epsilon=1e-4        # Needs to match setting used in speedemon analyses

project_dir=".."    # Must run this script from its directory

bin_dir="${project_dir}/bin"
out_dir="${project_dir}/beast-output-${xml_prefix}"

pixi_toml_path="${project_dir}/pixi.toml"

combined_trees_path="${out_dir}/${xml_prefix}-combined.trees"
tree_sum_path="${out_dir}/${xml_prefix}-ctsa-results-summary.txt"

tree_file_args=()
for tree_file in "${out_dir}/${xml_prefix}-run-"*"-${xml_prefix}.trees"
do
    tree_file_args+=(-log "$tree_file")
done

if [ ${#tree_file_args[@]} -eq 0 ]
then
    echo "ERROR: No tree files were found." >&2
    exit 1
fi

# Run logcombiner to combine post-burnin trees into one file
pixi run --manifest-path "$pixi_toml_path" "${bin_dir}/logcombiner" -b "$burnin" "${tree_file_args[@]}" -o "$combined_trees_path"

# Run ClusterTreeSetAnalyser to summarize speedemon results
pixi run --manifest-path "$pixi_toml_path" "${bin_dir}/applauncher" ClusterTreeSetAnalyser -b 0 -trees "$combined_trees_path" -epsilon "$epsilon" -out "$tree_sum_path"
