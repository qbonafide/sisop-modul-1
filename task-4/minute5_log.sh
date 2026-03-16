#!/bin/bash

dir_pantau="$HOME/metrics"
dir_root="$HOME"

mkdir -p $dir_pantau

ram_info=$(free -m | awk '/Mem:/ { print $2","$3","$4","$5","$6","$7}')
swap_info=$(free -m | awk '/Swap:/ { print $2","$3","$4}')
dir_size=$(du -sh $dir_root | awk '{ print $1 }')

timestamp=$(date +%Y%m%d%H%M%S)
file_name="$dir_pantau/metrics_$timestamp.log"

touch $file_name
echo "mem_total,mem_used,mem_free,mem_shared,mem_buff,mem_available,swap_total,swap_used,swap_free,path,path_size" >> $file_name
echo "$ram_info,$swap_info,$dir_root,$dir_size" >> $file_name
 
chmod 400 $file_name
