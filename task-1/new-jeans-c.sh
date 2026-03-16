#!/bin/bash

document_root=$(dirname "$0")

top_song=$(awk -F',' '$2 ~ /[0-9]+/ {a[$3]+=1;}
  END{for(i in a)print i","a[i];}' $document_root/DataStreamer.csv |
  sort -t, -k2 -nr | cut --delimiter=, -f1 | head -n 1)

echo "Lagu Teratas: ${top_song}"

song_detail=$(awk -F"," '$2=/'"${top_song}"'/ { print "Album: "$1", Tahun Rilis: "$3;}' $document_root/AlbumDetails.csv);

echo "${song_detail}"
