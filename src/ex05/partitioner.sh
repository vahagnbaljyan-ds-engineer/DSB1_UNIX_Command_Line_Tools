#!/bin/sh
sorted_dates=$(tail -n +2 ./ex03/hh_positions.csv | cut -d',' -f2 | sed 's/T.*//' | tr -d '"' | sort -u) 

for d in $sorted_dates
do
    echo "\"id\",\"created_at\",\"name\",\"as_test\",\"alternate_url\"" > "./ex05/${d}.csv"
    grep $d ./ex03/hh_positions.csv >> "./ex05/${d}.csv"
done