#!/bin/sh
(head -n 1 ./ex01/hh.csv && tail -n +2 ./ex01/hh.csv | sort -t',' -k2) > ./ex02/hh_sorted.csv
(head -n 1 ./ex02/hh_sorted.csv && tail -n +2 ./ex02/hh_sorted.csv | sort) > temp && mv temp ./ex02/hh_sorted.csv