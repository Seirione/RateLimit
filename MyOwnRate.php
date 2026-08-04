<?php
session_start(); // Start a session

class RateLimiter {
    private $limit;
    private $increment;
    private $cooldownTime;
    private $currentCount;
    private $lastAttemptTime;

    public function __construct($limit, $increment, $cooldownTime) {
        $this->limit = $limit;
        $this->increment = $increment;
        $this->cooldownTime = $cooldownTime;
        $this->currentCount = 0;
        $this->lastAttemptTime = 0;
    }

    public function rate() {
        $currentTime = time();

        // Check if in cooldown period
        if ($this->lastAttemptTime + $this->cooldownTime > $currentTime) {
            return "Cooldown period. Please wait before trying again.";
        }

        // Increment the count
        $this->currentCount += $this->increment;

        // Check if limit is reached
        if ($this->currentCount >= $this->limit) {
            $this->lastAttemptTime = $currentTime; // Set last attempt time
            $this->currentCount = 0; // Reset count for next period
            return "Limit reached. Please wait for cooldown.";
        }

        return "Current count: " . $this->currentCount;
    }

    // Method to reset the limiter (optional)
    public function reset() {
        $this->currentCount = 0;
        $this->lastAttemptTime = 0;
    }
}

class RateLimiterManager {
    public function getLimiter($userId, $limit, $increment, $cooldown) {
        if (!isset($_SESSION['limiters'][$userId])) {
            $_SESSION['limiters'][$userId] = new RateLimiter($limit, $increment, $cooldown);
        }
        return $_SESSION['limiters'][$userId];
    }
}

// Example usage
$rateLimiterManager = new RateLimiterManager();
$userId = $_SERVER['REMOTE_ADDR']; // Use IP address as user identifier
$rateLimiter = $rateLimiterManager->getLimiter($userId, 10, 1, 5); // Limit of 10, increment of 1, cooldown of 5 seconds

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    echo $userId . "<br>";
    echo $rateLimiter->rate();
    echo "This is the Request Limiter";

       // Unset the loggedin session variable
    unset($_SESSION['loggedin']);
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Rate Limiter</title>
</head>
<body>
    <form method="POST">
        <button type="submit">Click Me!</button>
        i
    </form>
</body>
</html>