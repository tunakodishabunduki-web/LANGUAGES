<!DOCTYPE html>
<html>
<head>
    <title>PHP Calculator</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; }
        form { display: inline-block; margin-top: 50px; }
        input[type="text"] { width: 200px; padding: 10px; font-size: 18px; }
        input[type="submit"] { padding: 10px 20px; font-size: 18px; margin: 5px; }
        .result { margin-top: 20px; font-size: 24px; }
    </style>
</head>
<body>
    <h1>Simple PHP Calculator</h1>
    <form method="post" action="">
        <input type="text" name="num1" placeholder="Enter first number" required><br><br>
        <select name="operator">
            <option value="+">+</option>
            <option value="-">-</option>
            <option value="*">*</option>
            <option value="/">/</option>
        </select><br><br>
        <input type="text" name="num2" placeholder="Enter second number" required><br><br>
        <input type="submit" value="Calculate">
    </form>

    <?php
    if ($_SERVER["REQUEST_METHOD"] == "POST") {
        $num1 = floatval($_POST['num1']);
        $num2 = floatval($_POST['num2']);
        $operator = $_POST['operator'];
        $result = 0;

        switch ($operator) {
            case '+':
                $result = $num1 + $num2;
                break;
            case '-':
                $result = $num1 - $num2;
                break;
            case '*':
                $result = $num1 * $num2;
                break;
            case '/':
                if ($num2 != 0) {
                    $result = $num1 / $num2;
                } else {
                    echo "<div class='result'>Error: Division by zero</div>";
                    exit;
                }
                break;
        }

        echo "<div class='result'>Result: $result</div>";
    }
    ?>
</body>
</html>