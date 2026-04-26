<!DOCTYPE html>
<html>
<head>
    <title>PHP Todo App</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 0 auto; padding: 20px; }
        .todo-item { margin: 10px 0; padding: 10px; border: 1px solid #ccc; }
        .completed { text-decoration: line-through; color: #888; }
        form { margin-bottom: 20px; }
    </style>
</head>
<body>
    <h1>Simple PHP Todo App</h1>
    <form method="post" action="">
        <input type="text" name="task" placeholder="Add new task" required>
        <input type="submit" name="add" value="Add Task">
    </form>

    <?php
    $file = 'todos.txt';

    if (!file_exists($file)) {
        file_put_contents($file, '');
    }

    if (isset($_POST['add'])) {
        $task = htmlspecialchars($_POST['task']);
        $todos = file($file, FILE_IGNORE_NEW_LINES);
        $todos[] = $task;
        file_put_contents($file, implode("\n", $todos) . "\n");
    }

    if (isset($_GET['delete'])) {
        $index = $_GET['delete'];
        $todos = file($file, FILE_IGNORE_NEW_LINES);
        unset($todos[$index]);
        file_put_contents($file, implode("\n", $todos) . "\n");
    }

    $todos = file($file, FILE_IGNORE_NEW_LINES);

    foreach ($todos as $index => $todo) {
        echo "<div class='todo-item'>";
        echo "<span>$todo</span>";
        echo " <a href='?delete=$index'>Delete</a>";
        echo "</div>";
    }
    ?>
</body>
</html>