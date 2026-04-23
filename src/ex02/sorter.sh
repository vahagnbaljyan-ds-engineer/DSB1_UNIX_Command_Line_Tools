#!/bin/sh
(head -n 1 ../ex01/hh.csv && tail -n +2 ../ex01/hh.csv | sort -t',' -k2) > hh_sorted.csv
(head -n 1 ../ex01/hh.csv && tail -n +2 ../ex01/hh.csv | sort) > hh_sorted.csv 