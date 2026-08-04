<?php

// Global array to store rate limiters for each user
$rateLimiters = [];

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
}

// Function to get or create a rate limiter for a user
function getRateLimiter($userId, $limit, $increment, $cooldown) {
    global $rateLimiters;

    if (!isset($rateLimiters[$userId])) {
        $rateLimiters[$userId] = new RateLimiter($limit, $increment, $cooldown);
    }

    return $rateLimiters[$userId];
}


// if (!empty($_SERVER['HTTP_X_FORWARDED_FOR'])) {
//     $userId = explode(',', $_SERVER['HTTP_X_FORWARDED_FOR'])[0]; // Take the first IP if multiple
// } else {
//     $userId = $_SERVER['REMOTE_ADDR'];
// }

// Example usage
$userId = $_SERVER['REMOTE_ADDR']; // Use IP address as user identifier
$rateLimiter = getRateLimiter($userId, 10, 1, 5); // Limit of 10, increment of 1, cooldown of 5 seconds

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    echo $rateLimiter->rate();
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
    </form>
</body>
</html>