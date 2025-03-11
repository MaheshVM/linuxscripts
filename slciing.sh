file_jpg="sample.jpg"
name=${file_jpg%.*}
echo File name is: $name

File name is: sample

file_jpg="sample.jpg"
name=${file_jpg#*.}
echo File name is: $name

File name is: jpg

##############################
word count
ubuntu@ip-172-31-11-27:~/script$ wc -l file1.sh
5 file1.sh
ubuntu@ip-172-31-11-27:~/script$ cat file1.sh | wc -l
5

ubuntu@ip-172-31-11-27:~/script$ wc -w file1.sh
12 file1.sh
ubuntu@ip-172-31-11-27:~/script$ wc -c file1.sh
60 file1.sh

ubuntu@ip-172-31-11-27:~/script$ wc file1.sh
 5 12 60 file1.sh
line word characters

ubuntu@ip-172-31-11-27:~/script$ wc file1.sh -L
19 file1.sh
longest line count


