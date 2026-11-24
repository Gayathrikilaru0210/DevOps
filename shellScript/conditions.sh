echo "Enter the marks"
read marks

if [ ${marks} -lt 30 ];then
    echo "fail"
elif [ ${marks} -lt 50 ];then
    echo "third class"
elif [ ${marks} -lt 70 ];then
    echo "second class"
elif [ ${marks} -lt 90 ];then
    echo "first class"
else 
    echo "distinction"
fi

echo "Enter the marks"
read marks

if (( ${marks} < 30 ));then
    echo "fail"
elif  (( ${marks} < 50 ));then
    echo "third class"
elif  (( ${marks} < 70 ));then
    echo "second class"
elif  (( ${marks} < 80 ));then
    echo "first class"
else 
    echo "distinction"
fi