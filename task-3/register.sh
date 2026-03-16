#!/bin/bash

document_root=$(dirname "$0")

mkdir -p "$document_root/cloud_storage"

function writeLog() {
  date=$(date +%Y/%m/%d\ %H:%M:%S)

  error_msg="${date} $1: $2 $3"

  touch $document_root/cloud_log.txt
  echo "$error_msg" >> $document_root/cloud_log.txt
}

function addUserCredential() {
  storagepath="${document_root}/cloud_storage"
  mkdir -p $storagepath

  if [ ! -f "$storagepath/users.txt" ]; then
    touch $storagepath/users.txt
  fi

  filepath="$storagepath/users.txt"

  # $1 -> username, $2 -> passwd
  echo "$1,$2" >> $filepath
}

function checkUserHasLoggedIn() {
  login_check=$(awk -F" " 'END { if(match($3,/LOGIN:/) && match($4,/INFO/) && match($8, /in/)) print $6; else print "no"}' $document_root/cloud_log.txt)  logout_confirm=0

  if [[ $login_check != "no" ]]; then
    echo "User is already logged in as ${login_check}? logout first to able to register"

    exit
  fi
}

cloud_log_file="$document_root/cloud_log.txt"
users_file="$document_root/cloud_storage/users.txt"

if [ -f $cloud_log_file ]; then
  checkUserHasLoggedIn
fi

username=""
password=""

printf "Masukkan Username: "
read username

printf "Masukkan Password: "
read password

len_passwd=${#password}

error=""
have_error=0;
check_user=""

if [ -f $users_file ]; then
  check_user=$(awk -F"," '{ a[$1]; } END { print (("'"${username}"'" in a) ? "yes" : "no")}' $document_root/cloud_storage/users.txt)
fi


if [[ $check_user == 'yes' ]]; then
  error='User already exists'
  have_error=1
fi

if ! [[ $len_passwd -gt 7 || $have_error != 1 ]]; then
  error='Password atleast have 8 characters'
  have_error=1
fi

if ! [[ $password =~ [a-z]+ || $have_error != 1 ]]; then
  error='Password must contains atleast 1 lowercase'
  have_error=1
fi

if ! [[ $password =~ [A-Z]+ || $have_error != 1 ]]; then
  error='Password must contains atleast 1 uppercase'
  have_error=1
fi

if ! [[ $password =~ [0-9]+ || $have_error != 1 ]]; then
  error='Password must contains atleast 1 number'
  have_error=1
fi

if ! [[ $password =~ [@#$%\&\*^~\(\)\[\-_=+]+ || $have_error == 1  ]]; then
  error='Password must contains atleast 1 special characters'
  have_error=1
fi

if [[ $password =~ cloud|storage && $have_error != 1 ]]; then
  error='Password must not contains any word of "cloud" or "storage"'
  have_error=1
fi

if [[ $password =~ ($username) && $have_error != 1 ]]; then
  error='Password must not contain any of the username'
  have_error=1
fi

if [[ $have_error == 1 ]]; then
  writeLog "REGISTER" "ERROR" "${error}"
  echo "ERROR: $error"
  exit
else
  writeLog "REGISTER" "INFO" "User registered successfully"
  addUserCredential "${username}" "${password}"
  echo "INFO: User registered successfully"
  exit
fi
