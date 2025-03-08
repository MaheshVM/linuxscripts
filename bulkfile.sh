Program to generate sequence bulk of files

#!/bin/bash

for name in $(seq 1 5)
do
        touch ${name}.txt
#       echo $name
done

ubuntu@ip-172-31-11-27:~/script$ sh file
ubuntu@ip-172-31-11-27:~/script$ ls
1.txt  2.txt  3.txt  4.txt  5.txt  file  file1.sh
