#!/bin/bash

document_root=$(pwd)

echo "Tanggal (MM/DD/YY) : "
read tanggal
echo "IP (192.168.1.x) : "
read ip

backup="$document_root/backup"
mkdir -p "$backup"

awk -F',' -v tanggal="$tanggal" -v ip="$ip" '{
	a=substr(ip, 11, 1)
	if (tanggal == $1 && a == $2){
	print "Pengguna saat itu adalah "$3"\nLog Aktivitas "$3
	found=1
	}
} END {if (found != 1) print "Data yang kamu cari tidak ada"}' $document_root/peminjaman_computer.csv

date=$(date -d "$tanggal" +"%d/%b/%Y")
date_log=$(date -d "$tanggal" +"%d/%m/%Y")

log=$(awk -v date="$date" -v ip="$ip" -v "dl=$date_log" '{
	a=substr($4, 2, 11)
	if (ip == $1 && a == date)
	{print "["dl substr($4, 13)"]: " substr($6, 2)" - " $7" - " $9}
}' access.log)

user=$(awk -F',' -v tanggal="$tanggal" -v ip="$ip" '{
        a=substr(ip, 11, 1)
        if (tanggal == $1 && a == $2){
        print $3
        }
}' $document_root/peminjaman_computer.csv)

file_name="${user}_$(date -d "$tanggal" +"%m%d%Y")_$(date +"%H%M%S").log"
echo "$log" > "$backup/$file_name"
