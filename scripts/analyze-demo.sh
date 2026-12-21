#!/usr/bin/env bash

mkdir -p reports
grep -Ei '^[0-9-]+ [0-9:]+ error ' logs/demo.log > reports/demo-errors.txt

