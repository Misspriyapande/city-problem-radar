#!/usr/bin/env python3

import csv
import sys

for row in csv.reader(sys.stdin):

    # Skip the CSV header
    if not row or row[0] == "complaint_id":
        continue

    # Extract city from the second column
    if len(row) == 7:
        city = row[1].strip()

        if city:
            print(f"{city}\t1")

