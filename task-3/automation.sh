#!/bin/bash

document_root=$(dirname "$0")

function checkUserLoggedIn() {
  login_check=$(awk -F" " 'END { if(match($3,/LOGIN:/) && match($4,/INFO/) && match($8, /in/)) print $6; else print "no"}' $document_root/cloud_log.txt)

  if [[ $login_check == "no" ]]; then
    echo "no"
  else
    echo $login_check
  fi
}

last_login=$(checkUserLoggedIn)

if [[ $last_login != "no" ]]; then
  if ! crontab -l | grep -q "download.sh" ; then
    (crontab -l ; echo "*/10 * * * * $document_root/download.sh $last_login") | crontab -
  fi
else
  crontab -l | grep -v 'download.sh' | crontab -
fi
