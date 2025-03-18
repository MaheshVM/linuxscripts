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

grep
-------
ubuntu@ip-172-31-11-27:~/script$ cat file3.txt

one
two
welcome
good morning
ubuntu@ip-172-31-11-27:~/script$ grep one file3.txt
one
ubuntu@ip-172-31-11-27:~/script$ grep one file3.txt file2.txt
file3.txt:one
file2.txt:one
ubuntu@ip-172-31-11-27:~/script$ cat file2.txt
one
two
three
happy
morning

ubuntu@ip-172-31-11-27:~/script$ grep -v one file3.txt   #will print except the word what we have given

two
welcome
good morning

number of time match appear
ubuntu@ip-172-31-11-27:~/script$ grep -c one file3.txt
1

list files which has matching pattern
ubuntu@ip-172-31-11-27:~/script$ grep -l one file2.txt file3.txt
file2.txt
file3.txt
The -L argument returns a list of
nonmatching files.

recursively search for a text in files contained in a file hierarchy
ubuntu@ip-172-31-11-27:~/script$ grep "one" -R -n
file1.sh:5:done
file:8:done

ignore case
ubuntu@ip-172-31-11-27:~/script$  grep -i "ONE" file3.txt
one

multiple matching patterns
ubuntu@ip-172-31-11-27:~/script$ grep -e one -e two file3.txt
one
two

match after the pattern
ubuntu@ip-172-31-11-27:~/script$ seq 10 | grep 5 -A 5
5
6
7
8
9
10

before the pattern match
ubuntu@ip-172-31-11-27:~/script$ seq 10 | grep 5 -B 5
1
2
3
4
5

The -A and -B options can be used together, or the -C option can be used to print the same
number of lines before and after the match:
 $ seq 10 | grep 5 -C 3
 2
 3
 4
 5
 6
 7
 8


