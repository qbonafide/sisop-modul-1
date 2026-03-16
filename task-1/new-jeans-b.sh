#!/bin/bash

document_root=$(dirname "$0")

top_song=$(awk -F',' '$2 ~ /[0-9]+/ {a[$3]+=1;}
  END{for(i in a)print i","a[i];}' $document_root/DataStreamer.csv |
  sort -t, -k2 -nr | cut --delimiter=, -f1 | head -n 1)

echo "Lagu Teratas: ${top_song}"

awk -F ',' \
'$3=/'"${top_song}"'/ && $2 ~ /[0-9]+/ { ++n; } 
END { 
  print "User Count: "n;
  if (n < 24) print "Maaf, Minji, total streamingnya tidak sesuai harapan :(";
  else print "Keren, Minji! Kamu hebat <3!";
}' $document_root/DataStreamer.csv

