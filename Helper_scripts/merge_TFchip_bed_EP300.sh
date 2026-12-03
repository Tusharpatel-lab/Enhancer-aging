#!/usr/bin/env bash

source <path/of/installation>/latest/bashbone/activate.sh

# the bed files are physically not present in the ../data/EP300/ folder because of size constrains
directory="../data/EP300/"

declare -A bed_files

while read -r line; do
  group=$(echo "$line" | awk '{print $1}')
  file=$(echo "$line" | awk '{print $2}')
  bed_files["$group"]+="$directory/$file "
done < ../data/to_merge_meta_EP300.bed  

# -----------------------
# Build commands
# -----------------------

declare -a cmds=()
for group in "${!bed_files[@]}"; do
	commander::makecmd -a cmds -v threads -v directory -v directory -c <<-CMD
		echo "Processing ID: $group"
		bedtools merge -i <(sort -k1,1 -k2,2n ${bed_files[$group]}) | \
		awk -v group="$group" '{print \$0"\t"group}' > "$directory/$group.bed"
	CMD
done

# Print the generated commands
commander::printcmd -a cmds

# Submit the commands to a job scheduler
commander::qsubcmd -v -n merging_beds -o sge -r -a cmds -i 50 -p threads -t 4


