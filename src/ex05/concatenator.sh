#!/bin/sh
files_names=$(ls ./ex05/*.csv)
echo "\"id\",\"created_at\",\"name\",\"as_test\",\"alternate_url\"" > "./ex05/hh_positions_new.csv"

for d in $files_names
do
    tail -n +2 $d >> "./ex05/hh_positions_new.csv"
done

rm $(ls ./ex05/*.csv | grep -v "./ex05/hh_positions_new.csv")