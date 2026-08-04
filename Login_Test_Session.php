<?php
session_start(); // Start the session

// Check if the user is already logged in
if (isset($_SESSION['loggedin']) && $_SESSION['loggedin'] === true) {
    // Redirect to the dashboard using JavaScript
    echo '<script type="text/javascript">
            window.location.href = "MyOwnRate.php";
          </script>';
    exit; // Stop further script execution
}

// Handle login form submission
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Assume login logic here (check username and password)

    // If login is successful
    $_SESSION['loggedin'] = true; // Set session variable
    // Redirect to dashboard or another page
    echo '<script type="text/javascript">
            window.location.href = "MyOwnRate.php";
          </script>';
    exit; // Stop further script execution
}

// Prevent caching of the login page
header("Cache-Control: no-store, no-cache, must-revalidate, max-age=0");
header("Cache-Control: post-check=0, pre-check=0", false);
header("Pragma: no-cache");
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Page</title>
</head>
<body>
    <form method="POST">
        <label for="username">Username:</label>
        <input type="text" id="username" name="username" required>
        
        <label for="password">Password:</label>
        <input type="password" id="password" name="password" required>
        
        <button type="submit">Login</button>
    </form>
</body>
</html>