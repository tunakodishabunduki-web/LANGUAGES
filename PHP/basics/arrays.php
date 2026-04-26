<?php
// arrays.php - PHP Arrays

$numbers = [1, 2, 3, 4, 5];
$fruits = ["apple", "banana", "orange"];

echo "Numbers: ";
foreach ($numbers as $num) {
    echo "$num ";
}
echo "<br>";

echo "Fruits: ";
foreach ($fruits as $fruit) {
    echo "$fruit ";
}
echo "<br>";

// Associative array
$person = ["name" => "John", "age" => 25, "city" => "New York"];

echo "Person: " . $person["name"] . " is " . $person["age"] . " years old from " . $person["city"] . "<br>";
?>