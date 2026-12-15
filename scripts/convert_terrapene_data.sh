#! /bin/bash

set -e

# Get path to directory of this script
script_dir="$( cd -P "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
project_dir="$(dirname "$script_dir")"
pixi_toml_path="${project_dir}/pixi.toml"

data_dir="${project_dir}/data"

if [ ! -e "$data_dir" ]
then
    mkdir "$data_dir"
fi

dryad_xml_path="${data_dir}/run1-from-dryad-martin-et-al-2021.xml"
nex_path="${data_dir}/terrapene.nex"

if [ -e "$nex_path" ]
then
    echo "Data file already exists: $nex_path"
    echo "If you really want to replace it, please delete it and rerun this script"
    exit 0
fi

script_path="${project_dir}/scripts/beast2_integer_to_nexus.py"

echo "Converting Terrapene data from XML to nexus format ..."
pixi run --manifest-path "$pixi_toml_path" python "$script_path" "${dryad_xml_path}" > "$nex_path"
echo "Nexus-formatted data written to $nex_path"
