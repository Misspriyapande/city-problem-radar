#!/usr/bin/env python3

import sys

current_city = None
current_count = 0

for line in sys.stdin:
    city, count = line.strip().split("\t")

    count = int(count)

    if city == current_city:
        current_count += count
    else:
        if current_city is not None:
            print(f"{current_city}\t{current_count}")

        current_city = city
        current_count = count

if current_city is not None:
    print(f"{current_city}\t{current_count}")
