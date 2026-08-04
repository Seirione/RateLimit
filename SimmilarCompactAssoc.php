<?php
// Class to represent a person
class Person {
    public $name;
    public $lastName;
    public $age;

    public function __construct($name, $lastName, $age) {
        $this->name = htmlspecialchars($name);
        $this->lastName = htmlspecialchars($lastName);
        $this->age = htmlspecialchars($age);
    }
}

// Initialize an array to hold submitted data
$data = [];

// Check if the form has been submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Collect the form data and create a new Person object
    $person = new Person($_POST['name'], $_POST['lastName'], $_POST['age']);
    
    // Store the object in the data array
    $data[] = $person;
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Submission</title>
    <style>
        table {
            width: 50%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            border: 1px solid #000;
            padding: 8px;
            text-align: left;
        }
    </style>
</head>
<body>

<h1>Submit Your Information</h1>
<form method="POST" action="">
    <label for="name">Name:</label><br>
    <input type="text" id="name" name="name" required><br><br>
    
    <label for="lastName">Last Name:</label><br>
    <input type="text" id="lastName" name="lastName" required><br><br>
    
    <label for="age">Age:</label><br>
    <input type="number" id="age" name="age" required><br><br>
    
    <input type="submit" value="Submit">
</form>

<?php if (!empty($data)): ?>
    <h2>Submitted Data</h2>
    <table>
        <tr>
            <th>Name</th>
            <th>Last Name</th>
            <th>Age</th>
        </tr>
        <?php foreach ($data as $entry): ?>
            <tr>
                <td><?php echo $entry->name; ?></td>
                <td><?php echo $entry->lastName; ?></td>
                <td><?php echo $entry->age; ?></td>
            </tr>
        <?php endforeach; ?>
    </table>
<?php endif; ?>

</body>
</html>