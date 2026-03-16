#!/bin/bash

document_root=$(dirname "$0")

download_path="$document_root/cloud_storage/downloads"

list_download_users=($(ls $download_path))

extension="zip"

for user in $list_download_users
do
  image_path="$download_path/$user"
  zip_path="$document_root/cloud_storage/archives/$user/"

  mkdir -p "$zip_path"
  timestamp=$(date +"%H-%d-%m-%Y")

  zip_name="archive_$timestamp.$extension"

  zip "$zip_path$zip_name" "$image_path"/*jpg

  rm -r "$image_path"
done
