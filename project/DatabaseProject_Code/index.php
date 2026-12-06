<?php
session_start();
if (isset($_SESSION['error'])) {
    echo "<p style='color:red'>" . $_SESSION['error'] . "</p>";
    unset($_SESSION['error']);
}
?>

<form method="post" action="process.php">
    Write SQL query here<br><br>
    <textarea name="sqlInput" rows="4" cols="50"></textarea><br><br>
    <button type="submit">Run</button>
    <button type="reset">Clear</button>
</form>