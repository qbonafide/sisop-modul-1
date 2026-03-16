#!/bin/bash

document_root=$(dirname "$0")

echo "Total Devices, Device Type"
device_count=$(awk -F "," 'NR > 1 { a[$7]+=1;} 
  END { for(i in a){ print a[i]","i; }}' $document_root/DataStreamer.csv |
  sort -t, -k2 -nr)

echo "${device_count}";
echo "";
echo "Total Views, Device Type"

device_streaming_count=$(awk -F"," 'NR > 1 {a[$7]+=$4; } 
  END { for(i in a){print a[i]","i;} }' $document_root/DataStreamer.csv | 
  sort -t, -k2 -nr)

echo "${device_streaming_count}"
echo ""

most_popular_device=$(echo "$device_count" | cut --delimiter=","  -f2 | head -n 1)
echo "Most used device: $most_popular_device"
echo ""

device_most_streamed=$(echo "$device_streaming_count" | cut --delimiter="," -f2 | head -n 1)
echo "Most Device used for streaming: $device_most_streamed"
echo ""

most_loyal_device=$(awk -F"," 'NR > 1 { a[$7]+=$4; ++n; } 
  END { for(i in a){ print a[i]/n","i; }}' $document_root/DataStreamer.csv |
  sort -t, -k1 -nr | cut --delimiter=, -f2 | head -n 1) 

echo "Most Loyal Device : ${most_loyal_device}"
