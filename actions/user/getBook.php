<?php
require_once '../config/db-connection.php';

if (isset($_GET['id'])) {
    $bookId = $_GET['id'];
    
    $stmt = $connection->prepare("SELECT * FROM books WHERE id = ?");
    $stmt->bind_param("i", $bookId);
    $stmt->execute();
    $result = $stmt->get_result();
    $book = $result->fetch_assoc();
    
    if (!$book) {
        header("Location: ../../page/home.php");
        exit();
    }
    
    $stmt->close();
} else {
    header("Location: ../../page/home.php");
    exit();
}
?>