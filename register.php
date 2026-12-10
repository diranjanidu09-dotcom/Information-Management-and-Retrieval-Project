
<?php
require_once "config/database.php";

$message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $name = trim($_POST["name"]);
    $email = trim($_POST["email"]);
    $role = $_POST["role"];
    $password = password_hash($_POST["password"], PASSWORD_DEFAULT);

    if ($role == "freelancer") {
        $stmt = $conn->prepare("INSERT INTO Freelancer (full_name, email, password_hash) VALUES (?, ?, ?)");
    } else {
        $stmt = $conn->prepare("INSERT INTO Client (client_name, email, password_hash) VALUES (?, ?, ?)");
    }

    $stmt->bind_param("sss", $name, $email, $password);

    if ($stmt->execute()) {
        $message = "Registration successful!";
    } else {
        $message = "Registration failed. Email may already exist.";
    }
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<section class="section">
    <h2>Create Account</h2>

    <p><?php echo htmlspecialchars($message); ?></p>

    <form method="POST">
        <input type="text" name="name" placeholder="Full Name" required>
        <br><br>

        <input type="email" name="email" placeholder="Email" required>
        <br><br>

        <input type="password" name="password" placeholder="Password" minlength="8" required>
        <br><br>

        <select name="role">
            <option value="freelancer">Freelancer</option>
            <option value="client">Client</option>
        </select>
        <br><br>

        <button type="submit">Register</button>
    </form>

    <p>Already registered? <a href="login.php">Login</a></p>
</section>

</body>
</html>
