[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/Ph837wyE)
| NRP | Name |
| :--------: | :------------: |
| 5025241054 | Andie Azril Alfrianto |
| 5025241060 | Christina Tan |
| 5025241061 | Ahmad Satrio Arrohman |

# Praktikum Modul 1 _(Module 1 Lab Work)_

</div>

### Daftar Soal _(Task List)_

- [Task 1 - New Jeans Global Teratas _(Top Global New Jeans)_](/task-1/)

- [Task 2 - Liburan Bersama Rudi _(Holiday with Rudi)_](/task-2/)

- [Task 3 - Ignatius Si Cloud Engineer _(Ignatius The Cloud Engineer)_](/task-3/)

- [Task 4 - Proxy Terbaik di New Eridu _(Best Proxy in New Eridu)_](/task-4/)

### Laporan Resmi Praktikum Modul 1 _(Module 1 Lab Work Report)_

#### Laporan Task 1 - Top Global New Jeans 

#### Soal 1 - Tampilkan username yang terdapat angka 2 dan tidak memiliki underscore
```bash
#!/bin/bash

document_root=$(dirname "$0")
arr=($(awk -F ',' '$2 !~ /_/ && $2 ~ /2+/ { print $2;}' $document_root/DataStreamer.csv))

count=${#arr[*]}

IFS=$'\n' sorted=($(LC_COLLATE=C sort -u <<< "${arr[*]}" )); unset IFS

echo "${sorted[@]}"

echo "jumlah: $count"
```

![daftar username yang terdapat angka 2 dan tidak memiliki underscore](/assets/task-1/new-jeans-a.png "SS hasil kode.")

##### Penjelasan
Variabel ```document_root``` mengambil dirname $0, yaitu direktori home.

Variabel arr menggunakan awk dengan separator koma, mengambil $2 atau username yang tidak memuat underscore dan $2 yang memiliki angka 2 yang setidaknya muncul sekali. Kemudian, print $2 untuk menampilkan. ```$document_root/DataStreamer.csv``` adalah path yang digunakan.

Variabel count menghitung jumlah elemen pada variabel arr.

IFS=$'\n' adalah separator yang memisahkan berdasarkan newline.

Variabel sorted akan mengurutkan semua elemen pada arr. ```LC_COLLATE``` untuk mengurutkan dari ASCII terkecil hingga terbesar.

Unset IFS untuk mengembalikan IFS seperti semula.

echo ```"${sorted[@]}"``` untuk menampilkan semua hasil variabel sorted

echo ```"jumlah: $count"``` untuk menampilkan total username yang ditemukan.

##### Kendala
Tidak ada karena soal ini cukup mudah.


#### Soal 2 - Tampilkan lagu yang paling banyak distreaming oleh user yang memiliki username berangka
```bash
#!/bin/bash

document_root=$(dirname "$0")

top_song=$(awk -F',' '$2 ~ /[0-9]+/ {a[$3]+=1;}
  END{for(i in a)print i","a[i];}' $document_root/DataStreamer.csv |
  sort -t, -k2 -nr | cut --delimiter=, -f1 | head -n 1)

echo "Lagu Teratas: ${top_song}"

awk -F ',' \
'$3=/'"${top_song}"'/ && $2 ~ /[0-9]+/ { ++n; } 
END { 
  print "User Count: "n;
  if (n < 24) print "Maaf, Minji, total streamingnya tidak sesuai harapan :(";
  else print "Keren, Minji! Kamu hebat <3!";
}' $document_root/DataStreamer.csv
```

![Lagu top oleh username berangka](/assets/task-1/new-jeans-b.png "SS hasil kode.")

##### Penjelasan
Variabel ```document_root``` mengambil dirname $0, yaitu direktori home.

Variabel ```top_song``` menggunakan awk dengan separator koma dan mengambil $2 atau username yang setidaknya memiliki sebuah angka antara 0 hingga 9. array ```a[$3]``` atau array songs akan bertambah setiap ditemukan username yang sesuai. Kemudian print i","a[i] untuk print lagu dan jumlah streamingnya. Kemudian sort -t untuk memisahkan menjadi kolom-kolom berdasarkan koma. -k2 untuk mengurutkan berdasarkan kolom kedua. -nr mengurutkan berdasarkan nilai terbesar hingga terkecil. lalu cut --delimiter=, -f1 artinya separator adalah koma dan ambil kolom pertama saja. head -n 1 artinya hanya tampilkan baris pertama. ,Maka output seharusnya akan menampilkan lagu paling top. 

echo "Lagu Teratas: ```${top_song}```" untuk menampilkan lagu paling populer.

Lalu, dilakukan awk dengan separator koma dan hitung user count pada ```top_song``` yang telah ditemukan. Jika user kurang dari 24 maka akan menampilkan output "Maaf, Minji, total streamingnya tidak sesuai harapan :(". Namun, jika user memenuhi persyaratan maka akan menampilkan output "Keren, Minji! Kamu hebat <3!". ```$document_root/DataStreamer.csv adalah path yang digunakan.```

##### Kendala
Tidak ada karena soal ini cukup mudah.

#### Soal 3 - Tampilkan nama album dan tahun rilis dari top song
```bash
#!/bin/bash

document_root=$(dirname "$0")

top_song=$(awk -F',' '$2 ~ /[0-9]+/ {a[$3]+=1;}
  END{for(i in a)print i","a[i];}' $document_root/DataStreamer.csv |
  sort -t, -k2 -nr | cut --delimiter=, -f1 | head -n 1)

echo "Lagu Teratas: ${top_song}"

song_detail=$(awk -F"," '$2=/'"${top_song}"'/ { print "Album: "$1", Tahun Rilis: "$3;}' $document_root/AlbumDetails.csv);

echo "${song_detail}"
```

![Nama album dan tahun rilis dari top song](/assets/task-1/new-jeans-c.png "SS hasil kode.")
 
##### Penjelasan
Variabel ```document_root``` mengambil dirname $0, yaitu direktori home.

Variabel ```top_song``` menggunakan awk dengan separator koma dan mengambil $2 atau username yang setidaknya memiliki sebuah angka antara 0 hingga 9. array ```a[$3]``` atau array songs akan bertambah setiap ditemukan username yang sesuai. Kemudian print i","a[i] untuk print lagu dan jumlah streamingnya. Kemudian sort -t untuk memisahkan menjadi kolom-kolom berdasarkan koma. -k2 untuk mengurutkan berdasarkan kolom kedua. -nr mengurutkan berdasarkan nilai terbesar hingga terkecil. lalu cut --delimiter=, -f1 artinya separator adalah koma dan ambil kolom pertama saja. head -n 1 artinya hanya tampilkan baris pertama. ,Maka output seharusnya akan menampilkan lagu paling top. 

echo "Lagu Teratas: ```${top_song}```" untuk menampilkan top song.

Variabel ```song_detail``` menggunakan awk dengan separator koma di mana akan mencari $2 yang berupa top song, kemudian print $1 atau nama album dan $3 atau tahun rilis berdasarkan di baris mana top song tersebut berada. ```$document_root/DataStreamer.csv adalah path yang digunakan.```

echo ```"${song_detail}"``` untuk menampilkan isi dari variabel song_detail.

##### Kendala
Tidak ada karena soal ini cukup mudah.

#### Soal 4 - Statistik berdasarkan device
```bash
#!/bin/bash

document_root=$(dirname "$0")

echo "Total Devices, Device Type"
device_count=$(awk -F "," 'NR > 1 { a[$7]+=1;} 
  END { for(i in a){ print a[i]","i; }}' $document_root/DataStreamer.csv |
  sort -t, -k2 -nr)

echo "${device_count}";
echo "";
echo "Total Views, Device Type"

device_streaming_count=$(awk -F"," 'NR > 1 {a[$7]+=$4; } 
  END { for(i in a){print a[i]","i;} }' $document_root/DataStreamer.csv | 
  sort -t, -k2 -nr)

echo "${device_streaming_count}"
echo ""

most_popular_device=$(echo "$device_count" | cut --delimiter=","  -f2 | head -n 1)
echo "Most used device: $most_popular_device"
echo ""

device_most_streamed=$(echo "$device_streaming_count" | cut --delimiter="," -f2 | head -n 1)
echo "Most Device used for streaming: $device_most_streamed"
echo ""

most_loyal_device=$(awk -F"," 'NR > 1 { a[$7]+=$4; ++n; } 
  END { for(i in a){ print a[i]/n","i; }}' $document_root/DataStreamer.csv |
  sort -t, -k1 -nr | cut --delimiter=, -f2 | head -n 1) 

echo "Most Loyal Device : ${most_loyal_device}"
```

![Statistik berdasarkan device](/assets/task-1/new-jeans-d.png "SS hasil kode.")

##### Penjelasan
Variabel ```device_count``` menggunakan awk dengan separator koma. NR>1 untuk mengambil dari baris 2 dan seterusnya. Setiap ditemukan $7 atau device yang sama maka array ```a[$7]``` akan bertambah 1. Lalu, dalam END dilakukan looping yang menampilkan total device dan jenis devicenya. sort -t untuk memisahkan menjadi kolom-kolom berdasarkan koma. -k2 untuk mengurutkan berdasarkan kolom kedua. -nr mengurutkan berdasarkan nilai terbesar hingga terkecil. Kemudian, echo ```"${device_count}"``` untuk menampilkan isi dari ```device_count.```

Variabel ```device_streaming_count``` menggunakan awk dengan separator koma. NR>1 untuk mengambil dari baris 2 dan seterusnya. array ```a[$7]``` akan terus ditotalkan dengan $4 setiap bertemu device yang sama. Lalu, dalam END dilakukan looping yang menampilkan total streaming dan jenis devicenya. Kemudian, echo ```"${device_streaming_count}"``` untuk menampilkan isi dari device_streaming_count.

Variabel ```most_popular_device``` akan mengambil kolom kedua dan baris pertama dari variabel ```device_count```.

Variabel ```device_most_streamed``` akan mengambil kolom kedua dan baris pertama dari variabel ```device_most_streamed```.

Variabel ```most_loyal_device``` menggunakan awk dengan separator koma. NR>1 untuk mengambil dari baris 2 dan seterusnya. Setiap bertemu $7 atau device yang sama maka array ```a[$7]``` akan ditotalkan dengan ```$4``` dan n akan bertambah 1. Lalu, dalam END dilakukan looping yang menampilkan jumlah a[i] yang dibagi dengan n dan i (total durasi/user). sort -t untuk memisahkan menjadi kolom-kolom berdasarkan koma. -k1 untuk mengurutkan berdasarkan kolom pertama. -nr mengurutkan berdasarkan nilai terbesar hingga terkecil. Lalu cut --delimiter=, -f2 artinya separator adalah koma dan ambil kolom kedua saja. head -n 1 artinya hanya tampilkan baris pertama. echo "Most Loyal Device : ${```most_loyal_device```}" untuk menampilkan isi dari ```most_loyal_device```.

##### Kendala
Pada awalnya, terdapat error pada ```device_count``` sehingga device desktop muncul 2 kali dalam array, seperti berikut
```bash
Desktop : 1
Tablet : 1796
Smart TV : 1819
Mobile : 1745
Desktop : 1756
```
Namun, error ini sudah teratasi dengan mengubah beberapa bagian pada kodingan.



### Laporan Task 2 - Liburan Bersama Rudi (Holiday with Rudi)

#### Soal 1 - Menampilkan total request setiap IP dan menampilkan jumlah dari setiap status code.

```bash
#!/bin/bash

document_root=$(pwd)

awk -F" " '{a[$1]++;}
END {for(i in a) print i" total request = "a[i]}' $document_root/access.log

awk -F" " '{a[$9]++}
END {for(i in a) print i " = " a[i]}' $document_root/access.log
```

![Total request setiap IP dan jumlah setiap status code](/assets/task-2/rudi-a.png 'SS hasil kode.')

##### Penjelasan

Variabel `document_root` berisi direktori saat ini yang digunakan dengan perintah pwd. awk pertama membaca file access.log dengan pemisah spasi dan menghitung jumlah permintaan berdasarkan alamat IP, lalu mencetak jumlah total permintaaan setiap IP. awk kedua juga membaca file acces.log dengan menghitung jumlah kemunculan kode status(kolom ke-9) dan mencetak jumlah setiap kode status

##### Kendala

-

#### Soal 2 - Menampilkan pengguna dan membuat file backup log aktivitas

```bash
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
```

![User](/assets/task-2/rudi-b-user.png 'SS hasil kode.')
![Log aktivitas user](/assets/task-2/rudi-b-log.png 'SS hasil kode.')

##### Penjelasan

Menerima inputan IP dan tanggal(m/d/y). Variabel `backup` untuk menyimpan direktori backup. Membuat folder backup jika belum ada lalu mendeklarasikan inputan ke dalam awk. Variabel `a` untuk menyimpan angka terakhir dari IP lalu membandingkan variabel `a` dengan kolom ke-2 dan inputan tanggal dengan kolom ke-1 dari file peminjaman_computer.csv. Jika data ada akan menampilkan "Pengguna saat itu adalah [Nama Pengguna Komputer] Log Aktivitas [Nama Pengguna Komputer]" dan jika data tidak ada "Data yang kamu cari tidak ada".

Kemudian mengonversi format tanggal yang dimasukkan ke dalam format yang sesuai dengan file log akses menggunakan perintah date, yaitu format `d/b/y` ke variabel `date` untuk pencarian di file access.log dan `d/m/y` untuk tampilan log ke variabel `date_log`. Lalu perintah awk membaca access.log, mencocokkan IP dengan kolom ke-1 dan tanggal dengan kolom ke-4. Jika ditemukan akan menampilkan format "[dd/mm/yyyy:hh:mm:ss]: Method - Endpoint - Status Code". Format tersebut dimasukkan ke variabel `log`.

Terakhir, mencari nama pengguna berdasarkan tanggal dan angka terakhir dari IP, lalu menyimpannya dalam variabel `user`. Nama file log dibuat dengan format "[Nama Pengguna]\_MMDDYYYY_HHMMSS.log". Log aktivitas kemudian disimpan ke dalam file tersebut di dalam folder backup.

##### Kendala

-

#### Soal 3 - Menampilkan user yang menemukan server error dengan Status Code 500

```bash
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
```

![User yang menemukan status code 500 terbanyak](/assets/task-2/rudi-c.png 'SS hasil kode.')

##### Penjelasan

Perintah awk digunakan untuk membaca access.log dan mengumpulkan jumlah status code 500 berdasarkan alamat IP (kolom ke-1), tanggal akses (kolom ke-4) dan dimasukkan ke variabel `data`. Data yang diperoleh diproses dalam perulangan while read, di mana tanggal dalam format `d/b/y` dikonversi ke format `m/d/y` dengan perintah split untuk mengambil nama bulan dan menggantinya dengan angka yang sesuai dan disimpan ke variabel `new_date`. Variabel `ip` untuk mengambil alamat IP. Variabel `last_num` untuk mengambil angka terakhir dari alamat IP. Variabel `jumlah` untuk mengambil kolom ke-3.

Selanjutnya membandingkan `last_num` dengan kolom ke-2 dan `new_date` dengan kolom ke-1 dari data peminjaman_computer.csv untuk mendapatkan user. Hasil dari perulangan tadi yang berupa user dan jumlah disimpan ke variabel `result`.Lalu mengelompokkan dan menjumlahkan berdasarkan pengguna. Jika jumlah sebelumnya lebih dari variabel `max` maka nilai `max` dan `nama` diperbarui dan menampilkan `nama" menemukan status code 500 sebanyak "max`

##### Kendala

Ada kesalahan saat memahami soal, di mana sebelumnya saya mengira mengambil jumlah terbanyak dari setiap tanggal

#### Laporan Task 3 - Ignatius Si Cloud Engineer _(Ignatius The Cloud Engineer)_

#### Soal 1 - Login dan Register Sistem

- register.sh

```bash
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
```

![Contoh register.sh ketika error](/assets/task-3/register_error_example.png)
![Contoh register.sh berhasil](/assets/task-3/register_success.png)

##### Penjelasan singkat mengenai program :

> Dalam `register.sh` pertama program akan menerima inputan dari user berupa username serta password setelah program melakukan prompt menggunakan perintah `read` kemudian program melakukan filter terhadap password yang hendak didaftarkan dengan syarat atau kriteria-kriteria tertentu. Apabila program mendeteksi adanya kekurangan kriteria maka proram langsung otomatis melakukan penambahan log dengan menggunakan fungsi `writeLog` yang didefinisikan di awal kode program `register.sh`. Apabila password memenuhi kriteria yang disyaratkan oleh program, maka program melakukan penambahan credential user dengan menggunakan fungsi `addUserCredential` dan mengakhiri program. Apabila terdapat user lain yang mencoba untuk register sedangkan sistem mendeteksi sudah ada user lain yang sudah login, maka prosedur register langsung dibatalkan.

##### Kesulitan yang dialami ketika membuat program :

> -

- login.sh

```bash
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
```

![Contoh login.sh ketika error](/assets/task-3/login_error.png)
![Contoh login.sh berhasil](/assets/task-3/login_success.png)
![Contoh login.sh ketika logout](/assets/task-3/logout.png)

##### Penjelasan singkat mengenai program :

> Dalam `login.sh`, pertama program akan menerima inputan dari user berupa username serta password setelah program melakukan prompt menggunakan perintah `read`. Kemudian program mulai mencari data user yang ada pada file `cloud_storage/users.txt` menggunakan `awk` untuk mengecek apakah terdapat username yang terdata di file tersebut, jika ada maka program mencari password yang berhubungan dengan username yang sudah didapat dan membandingkan dengan inputan yang user berikan. Jika keduanya sesuai dan ada didalam file `cloud_storage/users.txt` maka program membuat suatu log menggunakan fungsi `writeLog` yang menunjukkan bahwa terdapat user yang berhasil login, namun jika terdapat ketidaksesuaian data dari yang diinputkan oleh user dengan yang ada di `cloud_storage/users.txt` maka program membuat suatu log dengan error message yang ada di kode. Jika program mendeteksi ketika program dijalankan sudah terdapat user yang sudah login, maka program memberi sebuah prompt kepada user apakah ingin logout terlebih dahulu, mengingat bahwa sistem login di task-3 ini hanya dapat menghandle 1 user dalam 1 waktu.

##### Kesulitan yang dialami ketika membuat program :

> -

#### Soal 2 - Pengunduhan Gambar secara otomatis

- download.sh

```bash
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
```

![Contoh gambar yang sudah didownload](/assets/task-3/download.png)

##### Penjelasan singkat mengenai program :

> Dalam `download.sh` program akan menscrap suatu web untuk mendapatkan suatu url berupa gambar yang random, dalam hal ini kami menggunakan website [Unsplash](https://unsplash.com/) untuk mendapatkan gambar secara random menggunakan kombinasi command `curl,grep dan sed`. Untuk randomisasi, digunakan variabel `$RANDOM` untuk mendapatkan entry random dari array yang dihasilkan oleh variabel `scrapped_urls`. Selanjutnya untuk program mengetahui untuk user siapa yang sedang login dan sedang melakukan proses pendownloadan otomatis, maka dibutuhkan argumen ke-2 dalam menjalankan program `download.sh` berupa username user yang sudah login sebelumnya dengan memanfaatkan variabel `$1`. Kemudian pendownloadan dimulai dengan memanfaatkan command `wget` untuk melakukan proses pendownloadan gambar.

##### Kesulitan yang dialami ketika membuat program :

> Kesulitan yang dialami dalam pembuatan program adalah cara mendapatkan url gambar dari sumber menggunakan cara scrapping

- automation.sh

```bash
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
```

![Contoh automatisasi script ketika mendeteksi ada user login](/assets/task-3/download_automation.png)

##### Penjelasan singkat mengenai program :

> Dalam `automation.sh` dilakukan pengecekan apakah sudah ada yang login sebelumnya dengan melihat isi log file `cloud_log.txt` yang diimplementasikan dalam fungsi `checkUserLoggedIn`. Apabila program menemukan adanya user yang sudah login maka program melakukan penambahan cronjob untuk menjalankan `download.sh` dengan tambahan argumen berupa username user yang sudah login.
> Apabila ketika `automation.sh` tidak mendeteksi adanya user yang login, maka cronjob yang berisi untuk menjalankan `download.sh` dihapus dari crontab.

##### Kesulitan yang dialami ketika membuat program :

> -

- crontab

```
*/2 * * * * /home/$USER/praktikum-modul-1-b06/task-3/automation.sh
*/60 */2 * * * /home/$USER/praktikum-modul-1-b06/task-3/archive.sh
```

![Contoh crontab awal](/assets/task-3/crontab_awal.png)

##### Penjelasan singkat mengenai program :

> Dalam `crontab` berisi dua baris yang masing-masing menjalankan `automation.sh` dan `archive.sh`. Untuk `automation.sh` dijalankan dengan interval setiap 2 menit sesuai dengan step untuk cronjob tersebut, sedangkan `archive.sh` dijalankan setiap 2 jam sekali.

##### Kesulitan yang dialami ketika membuat program :

> -

#### Soal 3 - Pengarsipan Gambar

- archive.sh

```bash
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
```

![Contoh proses archiving untuk user testing](/assets/task-3/archive.png)

##### Penjelasan singkat mengenai program :

> Dalam `archive.sh` program melakukan listing menggunakan command `ls` untuk mengetahui username siapa saja yang sudah melakukan download di direktori `cloud_storage/downloads`. Setelah mendapatkan list berupa array yang berisikan username-username yang sudah melakukan download otomatis, maka kemudian program melakukan looping satu-per-satu dari username-username yang ada di array tersebut dan melakukan proses archiving dengan mengkompres seluruh file gambar yang ada dalam folder `cloud_storage/downloads/{nama_user}` menjadi sebuah file zip yang kemudian di simpan di `cloud_storage/archives/{nama_user}` dengan menggunakan command `zip`. Setelah melakukan prosedur kompresi zip, maka folder yang sebelumnya berisi gambar-gambar yang sudah terdownload otomatis berdasarkan user dihapus seluruhnya.

##### Kesulitan yang dialami ketika membuat program :

> -

#### Laporan task 4 - Proxy Terbaik di New Eridu

#### Soal 1 - Script pencatatan metrics setiap 5 menit

```bash
#!/bin/bash

dir_pantau="$HOME/metrics"
dir_root="$HOME"

mkdir -p $dir_pantau

ram_info=$(free -m | awk '/Mem:/ { print $2","$3","$4","$5","$6","$7}')
swap_info=$(free -m | awk '/Swap:/ { print $2","$3","$4}')
dir_size=$(du -sh $dir_root | awk '{ print $1 }')

timestamp=$(date +%Y%m%d%H%M%S)
file_name="$dir_pantau/metrics_$timestamp.log"

touch $file_name
echo "mem_total,mem_used,mem_free,mem_shared,mem_buff,mem_available,swap_total,swap_used,swap_free,path,path_size" >> $file_name
echo "$ram_info,$swap_info,$dir_root,$dir_size" >> $file_name

chmod 400 $file_name
```

![Isi dari log metrics](/assets/task-4/isi_metrics.png 'SS isi metrics')
![Log metrics yang dibuat setiap 5 menit](/assets/task-4/minute5_log.png 'SS metrics')

```bash
*/5 * * * * /$HOME/praktikum-modul-1-b06/task-4/minute5_log.sh
```

Crontab untuk membuat file metrics setiap 5 menit

##### Penjelasan

Variabel `dir_pantau` adalah path di mana folder metrics berada.

Variabel `dir_root` adalah path di mana home berada.

mkdir -p `$dir_pantau` untuk membuat folder metrics.

Variabel `ram_info` akan menyimpan nilai dari free -m, kemudian awk untuk mengambil nilai `$2, $3, $4, $5, $6, $7`.

Variabel `swap_info` akan menyimpan nilai dari free -m, kemudian awk untuk mengambil nilai `$2, $3, $4`.

Variabel `dir_size` akan menyimpan nilai dari du -sh `$HOME`, kemudian awk untuk mengambil nilai `$1`

Variabel `timestamp` untuk membuat tanggal dalam format Tahun, Bulan, Hari, Jam, Menit, Detik.

Variabel `file_name` untuk membuat file metrics dengan format `$dir_pantau/metrics_$timestamp.log`. Kemudian, touch `file_name` untuk membuat filenya. `echo "mem_total,mem_used,mem_free,mem_shared,mem_buff,mem_available,swap_total,swap_used,swap_free,path,path_size" >> $file_name` untuk memasukkan text ke dalam file metrics. `echo "$ram_info,$swap_info,$dir_root,$dir_size" >> $file_name` untuk memasukkan info yang telah didapat ke dalam file metrics.

`chmod 400 $file_name` agar hanya pemilik yang bisa membaca file.

###### Kendala

Pada awalnya, `minute5_log.sh` tidak membuat file setiap 5 menit padahal crontab sudah benar dan berjalan. Setelah dicek lagi, ternyata crontab tidak menemukan path untuk membuat file `minute5_log.sh`. Pada awalnya pada `$dir_root` dan `$dir_pantau` menggunakan `/home/$USER`, hal ini menyebabkan tidak crontab tidak dapat mendetect path di komputer milik Christina, tetapi terdetect di komputer milik Ahmad Satrio. Setelah diganti menjadi `$HOME` barulah bisa berjalan dengan benar dan membuat file log setiap 5 menit.

#### Soal 2 - Log agregrasi per jam

```bash
#!/bin/bash

document_root="$HOME/metrics/"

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
```

![Isi dari log agregrasi](/assets/task-4/isi_agg.png 'SS isi agg')
![Log agregrasi yang dibuat setiap jam](/assets/task-4/agg_log.png 'SS agg')

```bash
*/60 * * * * /$HOME/praktikum-modul-1-b06/task-4/agg_5min_to_hour.sh
```

##### Penjelasan

Variabel `document_root` adalah di mana path metrics berada.

Variabel `log_files` mencari file dengan format `'metrics_*.log'` dan mengecualikan file agg, -type f artinya mencari yang tipenya file dan -mmin 60 artinya cari file yang dibuat kurang dari sejam sebelumnya.

```
if [ -z "$log_files" ]; then
  exit
fi
```

ini untuk mengecek apakah `log_files` kosong atau tidak. Jika kosong, akan langsung exit.

Variabel `minimum` menggunakan awk dengan separator koma dan `FNR==2` artinya mengecek mulai dari baris kedua. Lalu, setiap `mem_total` dan lainnya akan diassign ke array yang kemudian akan diurutkan menggunakan asort. Lalu, diprint semua array diprint pada indeks pertama saja karena indeks pertama sudah pasti nilai minimum dari setiap arraynya. `$log_files` untuk mengambil file-file yang terdapat di dalamnya.

Variabel `maximum` menggunakan awk dengan separator koma dan `FNR==2` artinya mengecek mulai dari baris kedua. Lalu, setiap `mem_total` dan lainnya akan diassign ke array yang kemudian akan diurutkan menggunakan asort. Lalu, diprint semua array diprint pada indeks ke-n saja karena indeks ke-n sudah pasti nilai maximum dari setiap arraynya. `$log_files` untuk mengambil file-file yang terdapat di dalamnya.

Variabel `average` menggunakan awk dengan separator koma dan `FNR==2` artinya mengecek mulai dari baris kedua. Lalu, setiap `mem_total` dan lainnya akan terus ditambahkan dan dijumlahkan. Untuk `path_size` mengambil substr yang berupa angka saja dan dikalikan 1000 untuk mengonversikan GB ke MB. Lalu, pada END dilakukan perhitungan dengan membagi setiap variabel dengan n untuk mendapat rata-ratanya. Lalu, dilakukan fungsi print untuk menampilkan hasilnya. `$log_files` untuk mengambil file-file yang terdapat di dalamnya.

Variabel `timestamp` untuk membuat tanggal dalam format Tahun, Bulan, Hari, dan Jam.

Variabel `file_name` untuk membuat file agg dengan format `$document_root/metrics_agg_$timestamp.log`. Kemudian, touch `file_name` untuk membuat filenya. `echo "type,mem_total,mem_used,mem_free,mem_shared,mem_buff,mem_available,swap_total,swap_used,swap_free,path,path_size" >> $filename` untuk memasukkan text ke dalam file agg. `echo "minimum,$minimum" >> $filename, echo "maximum,$maximum" >> $filename, echo "average,$average" >> $filename` untuk memasukkan nilai minimum, maksimum, dan rata-rata ke dalam file agg.

`chmod 400 $file_name` agar hanya pemilik yang bisa membaca file.

##### Kendala

Pada komputer milik Christina, isi dari log agg tidak menampilkan nilai minimum dan maximum seperti foto berikut.
![Isi dari log agregrasi Christina](/assets/task-4/error_agg.png 'SS isi agg')
Namun, pada komputer milik Ahmad Satrio, log agg menampilkan semua nilai minimum, maximum, dan juga average seperti foto berikut.
![Isi dari log agregrasi Ahmad Satrio](/assets/task-4/isi_agg.png 'SS isi agg')

#### Soal 3 - Pemantauan uptime serta average load

- uptime_monitor.sh

```bash
#!/bin/bash

document_root="/home/$USER/metrics"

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
```

![Program uptime_monitor.sh](/assets/task-4/uptime_monitor.png)

##### Penjelasan singkat mengenai program :

> Dalam `uptime_monitor.sh` pertama adalah mendapatkan nilai-nilai load average dari `/proc/loadavg` dan mengambil 3 nilai pertamanya dengan menggunakan `awk`. Kemudian untuk mendapatkan uptime dari command `uptime` diperlukan cara khusus, karena pengembalian string dari uptime kadang dapat berbeda tergantung berapa lama sistem telah berjalan. Untuk mendapatkan format yang dibutuhkan, maka terdapat 4 variabel `clock`, `days`, `minute_alt`, serta `hour_minute`. Masing-masing variabel digunakan untuk meng-handle kasus-kasus unik yang dikembalikan oleh output command `uptime`. Kemudian program membuat file uptime\_\*.log dengan nama file sesuai ketentuan soal. Kemudian di akhir program file log di ganti file permission nya untuk hanya dapat di baca oleh user pembuat menggunakan command `chmod` dengan mode `600`.

##### Kesulitan yang dialami ketika membuat program

> Kesulitan yang dialami adalah merubah string dari uptime ke bentuk format yang diharapkan soal

#### Soal 4 - Clean up log metrics

```bash
#!/bin/bash

document_root="$HOME/metrics"

log_list_to_be_deleted=$(find $document_root -name 'metrics_agg_*.log' -type f -cmin -1440 -mmin +720)

if [ -z "$log_list_to_be_deleted" ]; then
  exit
fi

rm -f $log_list_to_be_deleted
```

![Gambaran Output program cleanup_log.log](/assets/task-4/cleanup_log.png)

##### Penjelasan singkat mengenai program :

> Dalam `cleanup_log.sh` program mencari file metrics agregasi yang tanggal serta jam pembuatannya berada diantara pukul `00.00` sampai pukul `12.00` atau 12 jam pertama saat script `cleanup_log.sh` dijalankan tepat pada pukul `00.00` hari berikutnya. Cara untuk mendapatkan file-file tersebut adalah dengan memanfaatkan command `find` dengan argumen untuk menyeleksi nama file yang mempunyai pola `metrics_agg_*.log` dan argumen `-cmin` dan `-mmin` untuk mempersempit penyeleksian hanya untuk file yang dibuat pada 12 jam pertama saja. Kemudian jika tidak terdapat list file apapun, maka program langsung keluar. Jika ada maka script menjalankan perintah `rm -f` dengan argumen list file dari hasil penyeleksian file-file yang dilakukan diatas sebelumnya. Dalam contoh output, kami memodifikasi sedikit program agar script `cleanup_log.sh` agar dapat berjalan karena script ini hanya memanfaatkan waktu pembuatan file dan tidak nama fil

##### Kesulitan yang dialami ketika membuat program

> Kesulitan yang dialami adalah untuk mengetahui file mana saja yang perlu dihapus

- crontab untuk uptime_monitor.sh dan cleanup_log.sh

```
*/60 * * * * $HOME/praktikum-modul-1-b06/task-4/uptime_monitor.sh
0 0 * * * $HOME/praktikum-modul-1-b06/task-4/cleanup_log.sh
```

###### Penjelasan singkat

> Dalam file crontab, untuk setiap 60 menit sesuai di baris pertama crontab `*/60 * * * *` yang berarti script selanjutnya akan dijalankan setiap 60 menit sekali, yakni script `uptime_monitor.sh` sesuai dengan soal dan setiap pukul `00.00` maka dijalankan script `cleanup_log.sh` sesuai dengan baris kedua di crontab `0 0 * * *` dua angka 0 di crontab berarti dijalankan ketika menit 0 serta jam 0 atau dalam kata lain pada pukul `00.00`.

###### Kendala

> Untuk penulisan crontab tidak ada kendala apapun.