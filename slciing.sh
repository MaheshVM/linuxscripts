file_jpg="sample.jpg"
name=${file_jpg%.*}
echo File name is: $name

File name is: sample

file_jpg="sample.jpg"
name=${file_jpg#*.}
echo File name is: $name

File name is: jpg


