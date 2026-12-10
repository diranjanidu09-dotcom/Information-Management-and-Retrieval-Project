
<?php
session_start();
require_once "config/database.php";

$message = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $email = trim($_POST["email"]);
    $password = $_POST["password"];
    $role = $_POST["role"];

    if ($role == "freelancer") {
        $sql = "SELECT freelancer_id AS id, full_name AS name, password_hash FROM Freelancer WHERE email = ?";
    } elseif ($role == "client") {
        $sql = "SELECT client_id AS id, client_name AS name, password_hash FROM Client WHERE email = ?";
    } else {
        $sql = "SELECT admin_id AS id, full_name AS name, password_hash FROM Admin WHERE email = ?";
    }

    $stmt = $conn->prepare($sql);
    $stmt->bind_param("s", $email);
    $stmt->execute();

    $user = $stmt->get_result()->fetch_assoc();

    if ($user && password_verify($password, $user["password_hash"])) {
        session_regenerate_id(true);

        $_SESSION["user_id"] = $user["id"];
        $_SESSION["user_name"] = $user["name"];
        $_SESSION["role"] = $role;

        if ($role == "freelancer") {
            header("Location: freelancer/dashboard.php");
        } elseif ($role == "client") {
            header("Location: client/dashboard.php");
        } else {
            header("Location: admin/dashboard.php");
        }
        exit;
    } else {
        $message = "Invalid email or password.";
    }
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<section class="section">
    <h2>Login</h2>

    <p><?php echo htmlspecialchars($message); ?></p>

    <form method="POST">
        <input type="email" name="email" placeholder="Email" required>
        <br><br>

        <input type="password" name="password" placeholder="Password" required>
        <br><br>

        <select name="role">
            <option value="freelancer">Freelancer</option>
            <option value="client">Client</option>
            <option value="admin">Admin</option>
        </select>
        <br><br>

        <button type="submit">Login</button>
    </form>

    <p>Don't have an account? <a href="register.php">Register</a></p>
</section>

</body>
</html>
