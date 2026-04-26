<?php
// functions.php - PHP Functions

function greet($name) {
    return "Hello, $name!";
}

function add($a, $b) {
    return $a + $b;
}

function is_even($num) {
    return $num % 2 == 0;
}

echo greet("World") . "<br>";
echo "5 + 3 = " . add(5, 3) . "<br>";
echo "Is 4 even? " . (is_even(4) ? "Yes" : "No") . "<br>";
?>