var1=10
var2=20

echo "The class is $CLASS"
echo "The Duration of the class is $DURATION"
echo "$(($var1+$var2))"

declare -i COUNT=5
COUNT=COUNT+1
echo "count is $COUNT"

FRUITS=("banana" "papaya" "mango")
echo "all fruits: ${FRUITS[@]}"
echo "second fruit: ${FRUITS[1]}"