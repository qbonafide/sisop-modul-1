#!/bin/bash

url="https://unsplash.com/s/photos/nature"

document_root=$(dirname "$0")
url_html=$(curl -s "$url")
scrapped_urls=($(grep -o 'https://images.unsplash.com/photo-[^"]*' <<< "$url_html" | sed 's/&.*//' | grep -e '?ixid'))

random_link="${scrapped_urls[$RANDOM % ${#scrapped_urls[@]}]}"

last_user="$1"

extension="jpg"
download_path="${document_root}/cloud_storage/downloads/${last_user}/"

mkdir -p "$download_path"

timestamp="$(date +"%H-%M_%d-%m-%Y")"
image_name="${timestamp}.$extension"

wget -q -O "$download_path/$image_name" "$random_link"
