#!/bin/bash

document_root=$(dirname "$0")

function writeLog() {
  date=$(date +%Y/%m/%d\ %H:%M:%S)

  error_msg="${date} $1: $2 $3"

  touch $document_root/cloud_log.txt
  echo "$error_msg" >> $document_root/cloud_log.txt
}

function checkUserHasLoggedIn() {
  login_check=$(awk -F" " 'END { if(match($3,/LOGIN:/) && match($4,/INFO/) && match($8, /in/)) print $6; else print "no"}' $document_root/cloud_log.txt)  
  logout_confirm=0

  if [[ $login_check != "no" ]]; then
    echo "User is already logged in as ${login_check}? logout user? [N/y]"
    
    read confirmation

    if [[ $confirmation == y ]]; then
      logout_confirm=1
    fi


    if [[ $logout_confirm == 1 ]]; then
      writeLog "LOGIN" "INFO" "User ${login_check} logged out"
    else
      exit
    fi
  fi
}

users_file="$document_root/cloud_storage/users.txt"

if [ ! -f $users_file ]; then
  echo "No Users have been registered yet"
  exit
fi

checkUserHasLoggedIn

x=0

while [[ $x != 1 ]]
do
  printf "Input Username: "
  read username

  printf "Input Password: "
  read password

  check_username=$(awk -F"," '{ a[$1]; } END { print (("'"${username}"'" in a) ? "yes" : "no")}' $document_root/cloud_storage/users.txt)
  if [[ $check_username == 'no' ]]; then
    writeLog "LOGIN" "ERROR" "ERROR Failed login attempt on user ${username}"
    echo "Username does not exist anywhere on database"
    continue
  fi

  check_password=$(awk -F"," '$1=/'"${password}"'/ { print $2; }' $document_root/cloud_storage/users.txt)
  if [[ $check_password != $password ]]; then
    writeLog "LOGIN" "ERROR" "ERROR Failed login attempt on user ${username}"
    echo "Password is wrong"
    continue
  fi


  writeLog "LOGIN" "INFO" "User ${username} logged in"
  echo "User ${username} is logged to system"
  exit
done
