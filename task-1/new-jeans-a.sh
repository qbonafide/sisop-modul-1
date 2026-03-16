#!/bin/bash

document_root=$(dirname "$0")
arr=($(awk -F ',' '$2 !~ /_/ && $2 ~ /2+/ { print $2;}' $document_root/DataStreamer.csv))

count=${#arr[*]}

IFS=$'\n' sorted=($(LC_COLLATE=C sort -u <<< "${arr[*]}" )); unset IFS

echo "${sorted[@]}"

echo "jumlah: $count"
