#!/bin/sh
awk -F ',' '
{
    if ($3 ~ /Junior/) {
        if ($3 ~ /Middle/) $3="\"Junior/Middle\""
        else $3="\"Junior\""
    }
    else if ($3 ~ /Middle/) {
        if ($3 ~ /Senior/) $3="\"Middle/Senior\""
        else $3="\"Middle\""
    }
    else if ($3 ~ /Senior/) $3="\"Senior\""
    else if ($3 ~ /name/) $3="\"name\""
    else $3="\"-\""
    print $0
}
' OFS=',' ./ex02/hh_sorted.csv > temp && mv temp ./ex03/hh_positions.csv