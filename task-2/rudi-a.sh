#!/bin/bash

document_root=$(pwd)

awk -F" " '{a[$1]++;}
END {for(i in a) print i" total request = "a[i]}' $document_root/access.log

awk -F" " '{a[$9]++} 
END {for(i in a) print i " = " a[i]}' $document_root/access.log