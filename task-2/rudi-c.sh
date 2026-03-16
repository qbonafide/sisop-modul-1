#!/bin/bash

document_root=$(pwd)

data=$(awk -F' ' '{
	if ($9 == 500)
	a[$1" "substr($4, 2, 11)]++
}END {for(i in a)
	print i, a[i]
}' $document_root/access.log)

result=$(echo "$data" | while read data;
do
	      new_date=$(echo "$data" | awk '{
        full_date=$2
        split(full_date, date_arr, "/")
        date=date_arr[1]
        month=date_arr[2]
        year=date_arr[3]

        if (month == "Jan") month="01";
        else if (month == "Feb") month="02";
        else if (month == "Mar") month="03";
        else if (month == "Apr") month="04";
        else if (month == "May") month="05";
        else if (month == "Jun") month="06";
        else if (month == "Jul") month="07";
        else if (month == "Aug") month="08";
        else if (month == "Sep") month="09";
        else if (month == "Oct") month="10";
        else if (month == "Nov") month="11";
        else if (month == "Dec") month="12";

        print month"/"date"/"year
	}')

	ip=$(echo "$data" | awk '{print $1}')
	last_num=$(echo "$ip" | awk -F'.' '{print $4}')

	jumlah=$(echo "$data" | awk '{print $3}')

	awk -F',' -v last_num="$last_num" -v new_date="$new_date" -v jumlah=$jumlah '{
		if (last_num == $2 && new_date == $1) print $3 " " jumlah
	}' $document_root/peminjaman_computer.csv
done)

echo "$result" | awk '{a[$1]+=$2} 
END {
	for (i in a){
		max=0
		if (a[i] > max){
		max=a[i]
		nama=i
		}
	}
	print nama" menemukan status code 500 sebanyak "max
}'