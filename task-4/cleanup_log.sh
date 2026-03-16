#!/bin/bash

document_root="$HOME/metrics"

log_list_to_be_deleted=$(find $document_root -name 'metrics_agg_*.log' -type f -cmin -1440 -mmin +720)

if [ -z "$log_list_to_be_deleted" ]; then
  exit
fi

rm -f $log_list_to_be_deleted
