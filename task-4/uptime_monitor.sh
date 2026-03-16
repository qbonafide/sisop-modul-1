#!/bin/bash

document_root="/home/$USER/metrics"

mkdir -p "$document_root"

load_avg=$(cat /proc/loadavg | awk -F " " '{ print $1","$2","$3}')

clock=$(uptime | awk -F" " '{print $1}')
days=$(uptime | awk -F" " '{ if(match($4,/day,/) || match($4,/days,/)) print $3; else print "0"; }')
minute_alt=$(uptime | awk -F" " '{ if(match($4,/min,/)) print $3;}')
hour_minute=$(uptime | awk -F" " '{ if(!match($4,/day,/) && !match($4,/days/)) print $3; else print $5;}')

days=$((days))
int_min=$((minute_alt))

if [[ $int_min -lt 10 ]]; then
  minute_alt="0$((minute_alt))"
fi

upt=$(uptime)

check=$(awk -F" " '{ print $4; }' <<< "$upt")
check_minute=""

if [[ ${check} == "day," || ${check} == "days," ]]; then
  check_minute="no"
else
  check_minute="yes"
fi

log_line=""

if [[ $days > 0 && $check_minute == "yes" ]]; then
  log_line="$clock up $days:00:$minute_alt,$load_avg"
elif [[ $days > 0 && $check_minute == "no" ]]; then
  log_line="$clock up $days:$hour_minute$load_avg"
elif [[ $check_minute == "yes" && $days == 0 ]]; then
  log_line="$clock up 0:$minute_alt,$load_avg"
else
  log_line="$clock up $hour_minute$load_avg"
fi

timestamp=$(date +"%Y%m%d%H")
filename="$document_root/uptime_$timestamp.log"

touch $filename

echo "uptime,load_avg_1min,load_avg_5min,load_avg_15min" >> $filename
echo "$log_line" >> $filename

chmod 600 $filename
