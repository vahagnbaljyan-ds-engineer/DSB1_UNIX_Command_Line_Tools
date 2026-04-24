#!/bin/sh
input_file="./ex00/hh.json"
output_file="./ex01/hh.csv"
filter_file="./ex01/filter.jq"

jq -r -f "$filter_file" "$input_file" > "$output_file"