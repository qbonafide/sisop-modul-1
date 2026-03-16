#!/bin/bash

document_root="$HOME/metrics/"

mkdir -p "$document_root"

log_files=$(find $document_root -name 'metrics_*.log' ! -name '*agg_*' -type f -mmin -60)

if [ -z "$log_files" ]; then
  exit
fi

minimum=$(awk -F',' 'FNR == 2 { 
    mem_total[n]=$1; 
    mem_used[n]=$2; 
    mem_free[n]=$3; 
    mem_shared[n]=$4; 
    mem_buff[n]=$5; 
    mem_available[n]=$6; 
    swap_total[n]=$7; 
    swap_used[n]=$8; 
    swap_free[n]=$9; 
    path_size[n]=$11; ++n; }
END { 
    asort(mem_total); asort(mem_used); 
    asort(mem_free); asort(mem_shared); 
    asort(mem_buff); asort(mem_available); 
    asort(swap_total); asort(swap_used); 
    asort(swap_free); asort(path_size) 
    print mem_total[1]","mem_used[1]","mem_free[1]","mem_shared[1]","mem_buff[1]","mem_available[1]","swap_total[1]","swap_used[1]","swap_free[1]","$10","path_size[1];
}' $log_files)

maximum=$(awk -F',' 'FNR == 2 { 
  mem_total[n]=$1; 
  mem_used[n]=$2; 
  mem_free[n]=$3; 
  mem_shared[n]=$4; 
  mem_buff[n]=$5; 
  mem_available[n]=$6; 
  swap_total[n]=$7; 
  swap_used[n]=$8; 
  swap_free[n]=$9; 
  path_size[n]=$11; 
  ++n; } END { 
  asort(mem_total); asort(mem_used); 
  asort(mem_free); asort(mem_shared); 
  asort(mem_buff); asort(mem_available); 
  asort(swap_total); asort(swap_used); 
  asort(swap_free); asort(path_size) 
  print mem_total[n]","mem_used[n]","mem_free[n]","mem_shared[n]","mem_buff[n]","mem_available[n]","swap_total[n]","swap_used[n]","swap_free[n]","$10","path_size[n];
}' $log_files)

average=$(awk -F',' 'FNR == 2 { 
    mem_total+=$1; 
    mem_used+=$2; 
    mem_free+=$3; 
    mem_shared+=$4; 
    mem_buff+=$5; 
    mem_available+=$6; 
    swap_total+=$7; 
    swap_used+=$8; 
    swap_free+=$9; 
    path_size+=(0+substr($11,1,2))*1000
    ++n; }
  END {
  print mem_total/n","mem_used/n","mem_free/n","mem_shared/n","mem_buff/n","mem_available/n","swap_total/n","swap_used/n","swap_free/n","$10","path_size/n"M";
  }' $log_files)

timestamp=$(date +"%Y%m%d%H")
filename="$document_root/metrics_agg_$timestamp.log"
touch $filename

echo "type,mem_total,mem_used,mem_free,mem_shared,mem_buff,mem_available,swap_total,swap_used,swap_free,path,path_size" >> $filename
echo "minimum,$minimum" >> $filename
echo "maximum,$maximum" >> $filename
echo "average,$average" >> $filename

chmod 400 $filename
