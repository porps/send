<?php
header('Content-Type: application/json');

$host = "localhost";
$username = "root";
$password = "";
$dbname = "travel_db";

$conn = new mysqli($host, $username, $password, $dbname);
if ($conn->connect_error) {
    die(json_encode(["error" => "Connection failed: " . $conn->connect_error]));
}

// List all categories your form uses
$categories = ['Flights', 'Hotels', 'Meals', 'Transport', 'Others'];

$totalAmount = 0;

// Loop through each category and update/insert the amount
foreach ($categories as $category) {
    if (isset($_POST[$category]) && $_POST[$category] !== '') {
        $amount = floatval($_POST[$category]);
        if ($amount <= 0) continue; // skip zero or negative values

        $totalAmount += $amount;

        // Check if category exists
        $checkExpense = $conn->prepare("SELECT amount FROM travel_expenses WHERE category = ?");
        $checkExpense->bind_param("s", $category);
        $checkExpense->execute();
        $result = $checkExpense->get_result();

        if ($result->num_rows > 0) {
            // Update existing
            $existing = $result->fetch_assoc()['amount'];
            $newAmount = $existing + $amount;

            $updateExpense = $conn->prepare("UPDATE travel_expenses SET amount = ? WHERE category = ?");
            $updateExpense->bind_param("ds", $newAmount, $category);
            $updateExpense->execute();
        } else {
            // Insert new
            $insertExpense = $conn->prepare("INSERT INTO travel_expenses (category, amount) VALUES (?, ?)");
            $insertExpense->bind_param("sd", $category, $amount);
            $insertExpense->execute();
        }
    }
}

// Get number of employees traveled from form
$employees = isset($_POST['employees']) ? intval($_POST['employees']) : 0;

// Get total sum of all expenses in travel_expenses table
$resultSum = $conn->query("SELECT SUM(amount) as total_expenses FROM travel_expenses");
$rowSum = $resultSum->fetch_assoc();
$totalExpenses = floatval($rowSum['total_expenses'] ?? 0);

// Get the latest stats to increment values
$statsResult = $conn->query("SELECT * FROM travel_stats ORDER BY id DESC LIMIT 1");
if ($statsResult && $statsResult->num_rows > 0) {
    $stats = $statsResult->fetch_assoc();

    $total_trips = $stats['total_trips'] + 1;
    $employees_traveled = $stats['employees_traveled'] + $employees;
    $business_days = $stats['business_days'];  // keep existing or update if needed

    // Calculate avg cost per employee based on all expenses and employees_traveled
    $avg_cost = $employees_traveled > 0 ? ($totalExpenses / $employees_traveled) : 0;

    // Insert new stats row
    $insertStat = $conn->prepare("INSERT INTO travel_stats (total_trips, business_days, employees_traveled, avg_cost) VALUES (?, ?, ?, ?)");
    $insertStat->bind_param("iiid", $total_trips, $business_days, $employees_traveled, $avg_cost);
    $insertStat->execute();

    echo json_encode(["success" => true, "message" => "Expense and stats updated.", "avg_cost" => $avg_cost]);
} else {
    // If no stats yet, insert initial row
    $total_trips = 1;
    $employees_traveled = $employees;
    $business_days = 0;  // or default
    $avg_cost = $employees_traveled > 0 ? ($totalExpenses / $employees_traveled) : 0;

    $insertStat = $conn->prepare("INSERT INTO travel_stats (total_trips, business_days, employees_traveled, avg_cost) VALUES (?, ?, ?, ?)");
    $insertStat->bind_param("iiid", $total_trips, $business_days, $employees_traveled, $avg_cost);
    $insertStat->execute();

    echo json_encode(["success" => true, "message" => "Expense and stats initialized.", "avg_cost" => $avg_cost]);
}

$conn->close();
?>
