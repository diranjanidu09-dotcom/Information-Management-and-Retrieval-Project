
<?php
require_once "config/database.php";
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AI Freelance Platform</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<header>
    <div class="logo">AI Freelance</div>
    <nav>
        <a href="index.php">Home</a>
        <a href="#services">Services</a>
        <a href="#about">About</a>
        <a href="login.php">Login</a>
        <a href="register.php">Register</a>
    </nav>
</header>

<section class="hero">
    <h1>Find the Best AI Freelancers</h1>
    <p>Connect with talented professionals and bring your AI projects to life.</p>
    <a href="register.php" class="button">Get Started</a>
</section>

<section id="services" class="section">
    <h2>Our AI Services</h2>

    <div class="service-container">
        <?php
        $result = $conn->query("SELECT * FROM AIService");

        if ($result && $result->num_rows > 0) {
            while ($service = $result->fetch_assoc()) {
                echo "<div class='service-card'>";
                echo "<h3>" . htmlspecialchars($service['service_name']) . "</h3>";
                echo "<p>" . htmlspecialchars($service['description'] ?? '') . "</p>";
                echo "</div>";
            }
        }
        ?>
    </div>
</section>

<section id="about" class="section">
    <h2>About Our Platform</h2>
    <p>We connect clients with skilled AI freelancers.</p>
</section>

<footer>
    <p>Copyright 2026 AI Freelance Platform</p>
</footer>

</body>
</html>
