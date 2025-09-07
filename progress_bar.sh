#!/usr/bin/env bash

progress-bar() {
	local index=$1
	local length=$2
	local prsentage=$((index * 100 / length))

	echo "processing $index/$length $prsentage%"
	
	local i
	local pBar='['
	for ((i = 0; i < prsentage; i++)); do
		pBar+='|'
	done
	for ((i = prsentage; i < 100; i++)); do
		pBar+=' '
	done
	pBar+=']'
	echo $pBar
}

shopt -s globstar nullglob

echo "Searching for files ..."

files=(./**/*cache)
len=${#files[@]}

echo "Found $len Files."

i=0
for file in "${files[@]}"; do
	progress-bar $((i+1)) $len
	((i++))
done
