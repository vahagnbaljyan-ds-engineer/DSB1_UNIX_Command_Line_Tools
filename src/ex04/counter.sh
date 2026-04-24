#!/bin/sh
echo "\"name\",\"count\"" > ./ex04/hh_uniq_positions.csv
tail -n +2 ./ex03/hh_positions.csv |
cut -d ',' -f 3 |
sort |
uniq -c |
awk '{print $2 "\"," $1}' |
sort -t',' -k2 -rn >> ./ex04/hh_uniq_positions.csv