<?php
session_start();
$data = []; // Initialize an array to hold submitted data

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    if (isset($_POST['submit_button'])) {
        $email = htmlspecialchars($_POST['email']);
        $last_name = htmlspecialchars($_POST['last_name']);

        // Initialize session data if it doesn't exist
        if (!isset($_SESSION['data'])) {
            $_SESSION['data'] = [];
        }
        $_SESSION['data'][] = ['email' => $email, 'last_name' => $last_name];
        header("Location: LoginPage.php");
        exit();
    }
}
?>