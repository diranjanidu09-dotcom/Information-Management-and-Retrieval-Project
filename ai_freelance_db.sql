-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 10, 2026 at 08:48 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ai_freelance_db`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_freelancer_proposals` (IN `p_freelancer_id` INT)   BEGIN
    SELECT
        pr.proposal_id,
        pr.project_id,
        p.project_title,
        pr.proposed_budget,
        pr.estimated_days,
        pr.proposal_status
    FROM Proposal pr
    JOIN Project p
        ON pr.project_id = p.project_id
    WHERE pr.freelancer_id = p_freelancer_id;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_projects_by_status` (IN `p_status` VARCHAR(30))   BEGIN
    SELECT *
    FROM Project
    WHERE project_status = p_status;
END$$

--
-- Functions
--
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_freelancer_average_rating` (`p_freelancer_id` INT) RETURNS DECIMAL(5,2) READS SQL DATA BEGIN
    DECLARE avg_rating DECIMAL(5,2);

    SELECT AVG(r.rating)
    INTO avg_rating
    FROM Review r
    JOIN Assignment a
        ON r.assignment_id = a.assignment_id
    JOIN Proposal p
        ON a.proposal_id = p.proposal_id
    WHERE p.freelancer_id = p_freelancer_id
    AND r.reviewer_type = 'Client';

    RETURN IFNULL(avg_rating, 0);
END$$

CREATE DEFINER=`root`@`localhost` FUNCTION `fn_freelancer_total_payments` (`p_freelancer_id` INT) RETURNS DECIMAL(12,2) READS SQL DATA BEGIN
    DECLARE total_payments DECIMAL(12,2);

    SELECT COALESCE(SUM(pay.amount), 0)
    INTO total_payments
    FROM Payment pay
    JOIN Assignment a
        ON pay.assignment_id = a.assignment_id
    JOIN Proposal p
        ON a.proposal_id = p.proposal_id
    WHERE p.freelancer_id = p_freelancer_id
    AND pay.payment_status = 'Completed';

    RETURN total_payments;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `admin_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `admin_role` enum('Super Admin','Moderator') DEFAULT 'Moderator',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`admin_id`, `full_name`, `email`, `password_hash`, `admin_role`, `created_at`) VALUES
(1, 'Admin One', 'admin1@example.com', 'DEMO_ONLY', 'Super Admin', '2026-12-06 06:45:53'),
(2, 'Admin Two', 'admin2@example.com', 'DEMO_ONLY', 'Moderator', '2026-12-06 06:45:53'),
(3, 'Admin Three', 'admin3@example.com', 'DEMO_ONLY', 'Moderator', '2026-12-06 06:45:53'),
(4, 'Admin Four', 'admin4@example.com', 'DEMO_ONLY', 'Moderator', '2026-12-06 06:45:53'),
(5, 'Admin Five', 'admin5@example.com', 'DEMO_ONLY', 'Moderator', '2026-12-06 06:45:53'),
(6, 'Admin Six', 'admin6@example.com', 'DEMO_ONLY', 'Moderator', '2026-12-06 06:45:53'),
(7, 'Admin Seven', 'admin7@example.com', 'DEMO_ONLY', 'Moderator', '2026-12-06 06:45:53'),
(8, 'Admin Eight', 'admin8@example.com', 'DEMO_ONLY', 'Moderator', '2026-12-06 06:45:53'),
(9, 'Admin Nine', 'admin9@example.com', 'DEMO_ONLY', 'Moderator', '2026-12-06 06:45:53'),
(10, 'Admin Ten', 'admin10@example.com', 'DEMO_ONLY', 'Moderator', '2026-12-06 06:45:53'),
(11, '	System Administrator', '	admin@example.com', '$2y$10$Z7YPABql95H.0qIlpE6hDe4EGoJvRoiWVkDtRCdxfYgJ.koVlj0M6', 'Super Admin', '2026-12-10 07:29:15');

-- --------------------------------------------------------

--
-- Table structure for table `aiservice`
--

CREATE TABLE `aiservice` (
  `service_id` int(11) NOT NULL,
  `service_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `aiservice`
--

INSERT INTO `aiservice` (`service_id`, `service_name`, `description`) VALUES
(1, 'AI Chatbot Development', 'Building intelligent chatbots'),
(2, 'Image Recognition', 'Identifying objects in images'),
(3, 'Text Generation', 'Generating written content'),
(4, 'Data Analysis', 'Analyzing business data'),
(5, 'Machine Learning Models', 'Developing predictive models'),
(6, 'AI Automation', 'Automating business processes'),
(7, 'Speech to Text', 'Converting audio into text'),
(8, 'Recommendation Systems', 'Building recommendation engines'),
(9, 'Sentiment Analysis', 'Analyzing customer opinions'),
(10, 'AI Consulting', 'Providing AI implementation advice');

-- --------------------------------------------------------

--
-- Table structure for table `aiskill`
--

CREATE TABLE `aiskill` (
  `skill_id` int(11) NOT NULL,
  `skill_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `aiskill`
--

INSERT INTO `aiskill` (`skill_id`, `skill_name`, `description`) VALUES
(1, 'Machine Learning', 'Building machine learning models'),
(2, 'Deep Learning', 'Developing deep neural networks'),
(3, 'Natural Language Processing', 'Processing human language'),
(4, 'Computer Vision', 'Analyzing images and videos'),
(5, 'Generative AI', 'Creating AI-generated content'),
(6, 'Data Analytics', 'Analyzing datasets'),
(7, 'Python AI Development', 'Building AI applications using Python'),
(8, 'Robotics', 'Developing intelligent robotic systems'),
(9, 'Speech Recognition', 'Converting speech into text'),
(10, 'Predictive Analytics', 'Predicting future outcomes');

-- --------------------------------------------------------

--
-- Table structure for table `assignment`
--

CREATE TABLE `assignment` (
  `assignment_id` int(11) NOT NULL,
  `proposal_id` int(11) NOT NULL,
  `agreed_amount` decimal(10,2) NOT NULL,
  `assigned_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `assignment_status` enum('Active','Completed','Cancelled') DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `assignment`
--

INSERT INTO `assignment` (`assignment_id`, `proposal_id`, `agreed_amount`, `assigned_at`, `assignment_status`) VALUES
(1, 1, 450.00, '2026-12-06 06:52:52', 'Active'),
(2, 2, 750.00, '2026-12-06 06:52:52', 'Active'),
(3, 3, 350.00, '2026-12-06 06:52:52', 'Active'),
(4, 4, 650.00, '2026-12-06 06:52:52', 'Active'),
(5, 5, 850.00, '2026-12-06 06:52:52', 'Active'),
(6, 6, 550.00, '2026-12-06 06:52:52', 'Active'),
(7, 7, 700.00, '2026-12-06 06:52:52', 'Active'),
(8, 8, 500.00, '2026-12-06 06:52:52', 'Active'),
(9, 9, 950.00, '2026-12-06 06:52:52', 'Active'),
(10, 10, 400.00, '2026-12-06 06:52:52', 'Active');

--
-- Triggers `assignment`
--
DELIMITER $$
CREATE TRIGGER `trg_accept_proposal` AFTER INSERT ON `assignment` FOR EACH ROW BEGIN
    UPDATE Proposal
    SET proposal_status = 'Accepted'
    WHERE proposal_id = NEW.proposal_id;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_complete_project` AFTER UPDATE ON `assignment` FOR EACH ROW BEGIN
    IF NEW.assignment_status = 'Completed'
       AND OLD.assignment_status <> 'Completed' THEN

        UPDATE Project p
        JOIN Proposal pr
            ON p.project_id = pr.project_id
        SET p.project_status = 'Completed'
        WHERE pr.proposal_id = NEW.proposal_id;

    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `client`
--

CREATE TABLE `client` (
  `client_id` int(11) NOT NULL,
  `client_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `organization_name` varchar(150) DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL,
  `account_status` enum('Active','Inactive','Suspended') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `client`
--

INSERT INTO `client` (`client_id`, `client_name`, `email`, `password_hash`, `phone`, `organization_name`, `country`, `account_status`, `created_at`) VALUES
(1, 'Peter Adams', 'peter@example.com', 'DEMO_ONLY', '0711111111', 'Tech Solutions', 'Sri Lanka', 'Active', '2026-12-06 06:50:29'),
(2, 'Mary Green', 'mary@example.com', 'DEMO_ONLY', '0712222222', 'Future AI Ltd', 'India', 'Active', '2026-12-06 06:50:29'),
(3, 'Robert King', 'robert@example.com', 'DEMO_ONLY', '0713333333', 'Digital World', 'USA', 'Active', '2026-12-06 06:50:29'),
(4, 'Linda Scott', 'linda@example.com', 'DEMO_ONLY', '0714444444', 'Smart Systems', 'UK', 'Active', '2026-12-06 06:50:29'),
(5, 'William Young', 'william@example.com', 'DEMO_ONLY', '0715555555', 'Data Experts', 'Australia', 'Active', '2026-12-06 06:50:29'),
(6, 'Patricia Hill', 'patricia@example.com', 'DEMO_ONLY', '0716666666', 'Creative Tech', 'Canada', 'Active', '2026-12-06 06:50:29'),
(7, 'Richard Baker', 'richard@example.com', 'DEMO_ONLY', '0717777777', 'AI Innovations', 'Singapore', 'Active', '2026-12-06 06:50:29'),
(8, 'Barbara Nelson', 'barbara@example.com', 'DEMO_ONLY', '0718888888', 'Next Generation', 'Sri Lanka', 'Active', '2026-12-06 06:50:29'),
(9, 'Joseph Carter', 'joseph@example.com', 'DEMO_ONLY', '0719999999', 'Global Robotics', 'Germany', 'Active', '2026-12-06 06:50:29'),
(10, 'Jennifer Mitchell', 'jennifer@example.com', 'DEMO_ONLY', '0710000000', 'Analytics Pro', 'Japan', 'Active', '2026-12-06 06:50:29'),
(11, 'John Silva', 'john123@gmail.com', '$2y$10$tco3R5WnRd18zK/uMoUpf.rnvCWq/09uCM1HU4IC4iJRqP7WT5rkW', NULL, NULL, NULL, 'Active', '2026-12-06 10:36:17'),
(12, 'Janidu Fernando', 'janidufernando97@gmail.com', '$2y$10$/g27b0uAOICc47fLAQwaouxEMp0uoIWwXbsjbvGjJM59BxXeyPUPG', NULL, NULL, NULL, 'Active', '2026-12-10 07:14:29');

-- --------------------------------------------------------

--
-- Table structure for table `freelancer`
--

CREATE TABLE `freelancer` (
  `freelancer_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `hourly_rate` decimal(10,2) DEFAULT 0.00,
  `account_status` enum('Active','Inactive','Suspended') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `freelancer`
--

INSERT INTO `freelancer` (`freelancer_id`, `full_name`, `email`, `password_hash`, `phone`, `country`, `bio`, `hourly_rate`, `account_status`, `created_at`) VALUES
(1, 'John Smith', 'john@example.com', 'DEMO_ONLY', '0771111111', 'Sri Lanka', 'Machine learning developer', 25.00, 'Active', '2026-12-06 06:50:02'),
(2, 'Sarah Jones', 'sarah@example.com', 'DEMO_ONLY', '0772222222', 'India', 'AI chatbot developer', 20.00, 'Active', '2026-12-06 06:50:02'),
(3, 'David Brown', 'david@example.com', 'DEMO_ONLY', '0773333333', 'United Kingdom', 'Data analyst', 30.00, 'Active', '2026-12-06 06:50:02'),
(4, 'Emily Wilson', 'emily@example.com', 'DEMO_ONLY', '0774444444', 'Australia', 'Computer vision specialist', 35.00, 'Active', '2026-12-06 06:50:02'),
(5, 'Michael Lee', 'michael@example.com', 'DEMO_ONLY', '0775555555', 'Singapore', 'Deep learning engineer', 40.00, 'Active', '2026-12-06 06:50:02'),
(6, 'Anna White', 'anna@example.com', 'DEMO_ONLY', '0776666666', 'Canada', 'NLP developer', 28.00, 'Active', '2026-12-06 06:50:02'),
(7, 'James Taylor', 'james@example.com', 'DEMO_ONLY', '0777777777', 'USA', 'Generative AI developer', 45.00, 'Active', '2026-12-06 06:50:02'),
(8, 'Sophia Martin', 'sophia@example.com', 'DEMO_ONLY', '0778888888', 'Sri Lanka', 'Python AI developer', 22.00, 'Active', '2026-12-06 06:50:02'),
(9, 'Daniel Clark', 'daniel@example.com', 'DEMO_ONLY', '0779999999', 'Germany', 'Robotics developer', 38.00, 'Active', '2026-12-06 06:50:02'),
(10, 'Olivia Hall', 'olivia@example.com', 'DEMO_ONLY', '0770000000', 'Japan', 'Predictive analytics specialist', 32.00, 'Active', '2026-12-06 06:50:02'),
(11, 'John Silva', 'john123@gmail.com', '$2y$10$CipokWE7ZnyPLDeasKqwGuoSTUpzD0KlW9FwGxY5P8hOpF203UUe6', NULL, NULL, NULL, 0.00, 'Active', '2026-12-06 08:00:09'),
(14, 'Admin', 'admin@example.com', '$2y$10$6OPQ4gYjKPfGfk0Rs64ocOzkviY/ynv31oGwu5wJsAojf9d9WEeJa', NULL, NULL, NULL, 0.00, 'Active', '2026-12-10 07:33:32');

-- --------------------------------------------------------

--
-- Table structure for table `freelancerservice`
--

CREATE TABLE `freelancerservice` (
  `freelancer_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `service_description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `freelancerservice`
--

INSERT INTO `freelancerservice` (`freelancer_id`, `service_id`, `service_description`) VALUES
(1, 5, 'Developing machine learning models'),
(2, 1, 'Creating AI chatbots'),
(3, 4, 'Providing data analysis services'),
(4, 2, 'Building image recognition systems'),
(5, 5, 'Developing deep learning models'),
(6, 9, 'Performing sentiment analysis'),
(7, 3, 'Creating AI-generated text'),
(8, 6, 'Automating business processes using AI'),
(9, 10, 'Providing AI consulting'),
(10, 8, 'Developing recommendation systems');

-- --------------------------------------------------------

--
-- Table structure for table `freelancerskill`
--

CREATE TABLE `freelancerskill` (
  `freelancer_id` int(11) NOT NULL,
  `skill_id` int(11) NOT NULL,
  `proficiency_level` enum('Beginner','Intermediate','Advanced','Expert') DEFAULT 'Beginner'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `freelancerskill`
--

INSERT INTO `freelancerskill` (`freelancer_id`, `skill_id`, `proficiency_level`) VALUES
(1, 1, 'Expert'),
(2, 5, 'Advanced'),
(3, 6, 'Expert'),
(4, 4, 'Advanced'),
(5, 2, 'Expert'),
(6, 3, 'Advanced'),
(7, 5, 'Expert'),
(8, 7, 'Intermediate'),
(9, 8, 'Advanced'),
(10, 10, 'Expert');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `payment_id` int(11) NOT NULL,
  `assignment_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `payment_method` varchar(50) DEFAULT NULL,
  `payment_status` enum('Pending','Completed','Failed','Refunded') DEFAULT 'Pending',
  `transaction_reference` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`payment_id`, `assignment_id`, `amount`, `payment_date`, `payment_method`, `payment_status`, `transaction_reference`) VALUES
(1, 1, 450.00, '2026-11-30 18:30:00', 'Bank Transfer', 'Completed', 'TXN001'),
(2, 2, 750.00, '2026-11-30 18:30:00', 'Credit Card', 'Completed', 'TXN002'),
(3, 3, 350.00, '2026-12-01 18:30:00', 'Bank Transfer', 'Pending', 'TXN003'),
(4, 4, 650.00, '2026-12-01 18:30:00', 'PayPal', 'Completed', 'TXN004'),
(5, 5, 850.00, '2026-12-02 18:30:00', 'Credit Card', 'Pending', 'TXN005'),
(6, 6, 550.00, '2026-12-02 18:30:00', 'Bank Transfer', 'Completed', 'TXN006'),
(7, 7, 700.00, '2026-12-03 18:30:00', 'PayPal', 'Pending', 'TXN007'),
(8, 8, 500.00, '2026-12-03 18:30:00', 'Credit Card', 'Completed', 'TXN008'),
(9, 9, 950.00, '2026-12-04 18:30:00', 'Bank Transfer', 'Pending', 'TXN009'),
(10, 10, 400.00, '2026-12-04 18:30:00', 'PayPal', 'Completed', 'TXN010');

-- --------------------------------------------------------

--
-- Table structure for table `project`
--

CREATE TABLE `project` (
  `project_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `project_title` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `budget` decimal(10,2) NOT NULL,
  `deadline` date DEFAULT NULL,
  `project_status` enum('Open','In Progress','Completed','Cancelled') DEFAULT 'Open',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `project`
--

INSERT INTO `project` (`project_id`, `client_id`, `project_title`, `description`, `budget`, `deadline`, `project_status`, `created_at`) VALUES
(1, 1, 'AI Chatbot', 'Develop a customer support chatbot', 500.00, '2027-01-15', 'Open', '2026-12-06 06:51:42'),
(2, 2, 'Image Recognition', 'Create an image recognition application', 800.00, '2027-01-20', 'Open', '2026-12-06 06:51:42'),
(3, 3, 'Data Analysis', 'Analyse business sales data using AI', 400.00, '2027-01-25', 'Open', '2026-12-06 06:51:42'),
(4, 4, 'Text Generation', 'Develop an AI text generation tool', 700.00, '2027-02-01', 'Open', '2026-12-06 06:51:42'),
(5, 5, 'Prediction System', 'Build a predictive analytics system', 900.00, '2027-02-05', 'Open', '2026-12-06 06:51:42'),
(6, 6, 'Speech Recognition', 'Create a speech recognition application', 600.00, '2027-02-10', 'Open', '2026-12-06 06:51:42'),
(7, 7, 'AI Automation', 'Automate business tasks using AI', 750.00, '2027-02-15', 'Open', '2026-12-06 06:51:42'),
(8, 8, 'Recommendation Tool', 'Develop a recommendation system', 550.00, '2027-02-20', 'Open', '2026-12-06 06:51:42'),
(9, 9, 'Robotics Project', 'Create an AI-powered robotics solution', 1000.00, '2027-02-25', 'Open', '2026-12-06 06:51:42'),
(10, 10, 'Sentiment Analysis', 'Analyse customer feedback using AI', 450.00, '2027-03-01', 'Open', '2026-12-06 06:51:42');

-- --------------------------------------------------------

--
-- Table structure for table `projectrequirement`
--

CREATE TABLE `projectrequirement` (
  `project_id` int(11) NOT NULL,
  `skill_id` int(11) NOT NULL,
  `requirement_level` enum('Beginner','Intermediate','Advanced','Expert') DEFAULT 'Beginner'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `projectrequirement`
--

INSERT INTO `projectrequirement` (`project_id`, `skill_id`, `requirement_level`) VALUES
(1, 5, 'Advanced'),
(2, 4, 'Advanced'),
(3, 6, 'Intermediate'),
(4, 3, 'Advanced'),
(5, 10, 'Expert'),
(6, 9, 'Intermediate'),
(7, 7, 'Advanced'),
(8, 1, 'Intermediate'),
(9, 8, 'Advanced'),
(10, 3, 'Intermediate');

-- --------------------------------------------------------

--
-- Table structure for table `proposal`
--

CREATE TABLE `proposal` (
  `proposal_id` int(11) NOT NULL,
  `project_id` int(11) NOT NULL,
  `freelancer_id` int(11) NOT NULL,
  `proposed_budget` decimal(10,2) NOT NULL,
  `estimated_days` int(11) NOT NULL,
  `cover_letter` text DEFAULT NULL,
  `proposal_status` enum('Pending','Accepted','Rejected') DEFAULT 'Pending',
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `proposal`
--

INSERT INTO `proposal` (`proposal_id`, `project_id`, `freelancer_id`, `proposed_budget`, `estimated_days`, `cover_letter`, `proposal_status`, `submitted_at`) VALUES
(1, 1, 2, 450.00, 10, 'I can develop your AI chatbot.', 'Pending', '2026-12-06 06:52:28'),
(2, 2, 4, 750.00, 15, 'I can build your image recognition system.', 'Pending', '2026-12-06 06:52:28'),
(3, 3, 3, 350.00, 7, 'I can analyse your business data.', 'Pending', '2026-12-06 06:52:28'),
(4, 4, 7, 650.00, 12, 'I can develop your text generation tool.', 'Pending', '2026-12-06 06:52:28'),
(5, 5, 10, 850.00, 18, 'I can build your prediction system.', 'Pending', '2026-12-06 06:52:28'),
(6, 6, 6, 550.00, 12, 'I can develop your speech recognition application.', 'Pending', '2026-12-06 06:52:28'),
(7, 7, 8, 700.00, 14, 'I can automate your business tasks.', 'Pending', '2026-12-06 06:52:28'),
(8, 8, 1, 500.00, 10, 'I can create your recommendation system.', 'Pending', '2026-12-06 06:52:28'),
(9, 9, 9, 950.00, 20, 'I can develop your robotics solution.', 'Pending', '2026-12-06 06:52:28'),
(10, 10, 6, 400.00, 8, 'I can build your sentiment analysis system.', 'Pending', '2026-12-06 06:52:28');

-- --------------------------------------------------------

--
-- Table structure for table `review`
--

CREATE TABLE `review` (
  `review_id` int(11) NOT NULL,
  `assignment_id` int(11) NOT NULL,
  `reviewer_type` enum('Client','Freelancer') NOT NULL,
  `rating` int(11) NOT NULL,
  `review_comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ;

--
-- Dumping data for table `review`
--

INSERT INTO `review` (`review_id`, `assignment_id`, `reviewer_type`, `rating`, `review_comment`, `created_at`) VALUES
(1, 1, 'Client', 5, 'Excellent chatbot development.', '2026-12-06 06:53:31'),
(2, 2, 'Client', 4, 'Very good image recognition work.', '2026-12-06 06:53:31'),
(3, 3, 'Client', 5, 'Excellent data analysis.', '2026-12-06 06:53:31'),
(4, 4, 'Client', 4, 'Good quality text generation tool.', '2026-12-06 06:53:31'),
(5, 5, 'Client', 5, 'Very professional work.', '2026-12-06 06:53:31'),
(6, 6, 'Client', 4, 'Good speech recognition application.', '2026-12-06 06:53:31'),
(7, 7, 'Client', 5, 'Excellent automation solution.', '2026-12-06 06:53:31'),
(8, 8, 'Client', 4, 'Useful recommendation system.', '2026-12-06 06:53:31'),
(9, 9, 'Client', 5, 'Excellent robotics development.', '2026-12-06 06:53:31'),
(10, 10, 'Client', 5, 'Very good sentiment analysis.', '2026-12-06 06:53:31');

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_freelancer_skills`
-- (See below for the actual view)
--
CREATE TABLE `vw_freelancer_skills` (
`freelancer_id` int(11)
,`full_name` varchar(100)
,`skill_name` varchar(100)
,`proficiency_level` enum('Beginner','Intermediate','Advanced','Expert')
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_project_details`
-- (See below for the actual view)
--
CREATE TABLE `vw_project_details` (
`project_id` int(11)
,`project_title` varchar(150)
,`description` text
,`budget` decimal(10,2)
,`deadline` date
,`project_status` enum('Open','In Progress','Completed','Cancelled')
,`client_name` varchar(100)
,`organization_name` varchar(150)
);

-- --------------------------------------------------------

--
-- Structure for view `vw_freelancer_skills`
--
DROP TABLE IF EXISTS `vw_freelancer_skills`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_freelancer_skills`  AS SELECT `f`.`freelancer_id` AS `freelancer_id`, `f`.`full_name` AS `full_name`, `s`.`skill_name` AS `skill_name`, `fs`.`proficiency_level` AS `proficiency_level` FROM ((`freelancer` `f` join `freelancerskill` `fs` on(`f`.`freelancer_id` = `fs`.`freelancer_id`)) join `aiskill` `s` on(`fs`.`skill_id` = `s`.`skill_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_project_details`
--
DROP TABLE IF EXISTS `vw_project_details`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_project_details`  AS SELECT `p`.`project_id` AS `project_id`, `p`.`project_title` AS `project_title`, `p`.`description` AS `description`, `p`.`budget` AS `budget`, `p`.`deadline` AS `deadline`, `p`.`project_status` AS `project_status`, `c`.`client_name` AS `client_name`, `c`.`organization_name` AS `organization_name` FROM (`project` `p` join `client` `c` on(`p`.`client_id` = `c`.`client_id`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `aiservice`
--
ALTER TABLE `aiservice`
  ADD PRIMARY KEY (`service_id`),
  ADD UNIQUE KEY `service_name` (`service_name`);

--
-- Indexes for table `aiskill`
--
ALTER TABLE `aiskill`
  ADD PRIMARY KEY (`skill_id`),
  ADD UNIQUE KEY `skill_name` (`skill_name`);

--
-- Indexes for table `assignment`
--
ALTER TABLE `assignment`
  ADD PRIMARY KEY (`assignment_id`),
  ADD UNIQUE KEY `proposal_id` (`proposal_id`);

--
-- Indexes for table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`client_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `freelancer`
--
ALTER TABLE `freelancer`
  ADD PRIMARY KEY (`freelancer_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `freelancerservice`
--
ALTER TABLE `freelancerservice`
  ADD PRIMARY KEY (`freelancer_id`,`service_id`),
  ADD KEY `service_id` (`service_id`);

--
-- Indexes for table `freelancerskill`
--
ALTER TABLE `freelancerskill`
  ADD PRIMARY KEY (`freelancer_id`,`skill_id`),
  ADD KEY `skill_id` (`skill_id`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`payment_id`),
  ADD UNIQUE KEY `transaction_reference` (`transaction_reference`),
  ADD KEY `assignment_id` (`assignment_id`);

--
-- Indexes for table `project`
--
ALTER TABLE `project`
  ADD PRIMARY KEY (`project_id`),
  ADD KEY `client_id` (`client_id`);

--
-- Indexes for table `projectrequirement`
--
ALTER TABLE `projectrequirement`
  ADD PRIMARY KEY (`project_id`,`skill_id`),
  ADD KEY `skill_id` (`skill_id`);

--
-- Indexes for table `proposal`
--
ALTER TABLE `proposal`
  ADD PRIMARY KEY (`proposal_id`),
  ADD KEY `freelancer_id` (`freelancer_id`),
  ADD KEY `idx_proposal_project_id` (`project_id`);

--
-- Indexes for table `review`
--
ALTER TABLE `review`
  ADD PRIMARY KEY (`review_id`),
  ADD UNIQUE KEY `assignment_id` (`assignment_id`,`reviewer_type`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `aiservice`
--
ALTER TABLE `aiservice`
  MODIFY `service_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `aiskill`
--
ALTER TABLE `aiskill`
  MODIFY `skill_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `assignment`
--
ALTER TABLE `assignment`
  MODIFY `assignment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `client`
--
ALTER TABLE `client`
  MODIFY `client_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `freelancer`
--
ALTER TABLE `freelancer`
  MODIFY `freelancer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `project`
--
ALTER TABLE `project`
  MODIFY `project_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `proposal`
--
ALTER TABLE `proposal`
  MODIFY `proposal_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `review`
--
ALTER TABLE `review`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `assignment`
--
ALTER TABLE `assignment`
  ADD CONSTRAINT `assignment_ibfk_1` FOREIGN KEY (`proposal_id`) REFERENCES `proposal` (`proposal_id`);

--
-- Constraints for table `freelancerservice`
--
ALTER TABLE `freelancerservice`
  ADD CONSTRAINT `freelancerservice_ibfk_1` FOREIGN KEY (`freelancer_id`) REFERENCES `freelancer` (`freelancer_id`),
  ADD CONSTRAINT `freelancerservice_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `aiservice` (`service_id`);

--
-- Constraints for table `freelancerskill`
--
ALTER TABLE `freelancerskill`
  ADD CONSTRAINT `freelancerskill_ibfk_1` FOREIGN KEY (`freelancer_id`) REFERENCES `freelancer` (`freelancer_id`),
  ADD CONSTRAINT `freelancerskill_ibfk_2` FOREIGN KEY (`skill_id`) REFERENCES `aiskill` (`skill_id`);

--
-- Constraints for table `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`assignment_id`) REFERENCES `assignment` (`assignment_id`);

--
-- Constraints for table `project`
--
ALTER TABLE `project`
  ADD CONSTRAINT `project_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`);

--
-- Constraints for table `projectrequirement`
--
ALTER TABLE `projectrequirement`
  ADD CONSTRAINT `projectrequirement_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`),
  ADD CONSTRAINT `projectrequirement_ibfk_2` FOREIGN KEY (`skill_id`) REFERENCES `aiskill` (`skill_id`);

--
-- Constraints for table `proposal`
--
ALTER TABLE `proposal`
  ADD CONSTRAINT `proposal_ibfk_1` FOREIGN KEY (`project_id`) REFERENCES `project` (`project_id`),
  ADD CONSTRAINT `proposal_ibfk_2` FOREIGN KEY (`freelancer_id`) REFERENCES `freelancer` (`freelancer_id`);

--
-- Constraints for table `review`
--
ALTER TABLE `review`
  ADD CONSTRAINT `review_ibfk_1` FOREIGN KEY (`assignment_id`) REFERENCES `assignment` (`assignment_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
