<?php
session_start();
include "validate.php";
include "config.php";

$sqlInput = "";

if (!empty($_POST['sqlInput'])) {
    $sqlInput = $_POST['sqlInput'];
} else {
    $_SESSION['error'] = "Input is invalid";
    header("location:index.php");
    exit;
}

if (has_drop($sqlInput)) {
    $_SESSION['error'] = "DROP operations are not allowed";
    header("location:index.php");
    exit;
}

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

try {
    $result = $conn->query($sqlInput);
    echo "<p>Query ran successfully: " . htmlspecialchars($sqlInput) . "</p>";

    if ($result instanceof mysqli_result) {
        echo "<table border='1'><tr>";
        foreach ($result->fetch_fields() as $field) {
            echo "<th>" . htmlspecialchars($field->name) . "</th>";
        }
        echo "</tr>";

        while ($row = $result->fetch_assoc()) {
            echo "<tr>";
            foreach ($row as $value) {
                echo "<td>" . htmlspecialchars($value ?? 'NULL') . "</td>";
            }
            echo "</tr>";
        }
        echo "</table>";
    } else {
        echo "<p>Rows affected: " . $conn->affected_rows . "</p>";
    }
} catch (mysqli_sql_exception $e) {
    echo "<p style='color:red'>Error: " . htmlspecialchars($e->getMessage()) . "</p>";
}

$conn->close();

echo "<p><a href='index.php'>Run another query</a></p>";