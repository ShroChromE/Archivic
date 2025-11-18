<?php
require_once '../config/db-connection.php';

$bookId = 1;

$stmt = $connection->prepare("SELECT * FROM books WHERE id = ?");
$stmt->bind_param("i", $bookId);
$stmt->execute();
$result = $stmt->get_result();
$favoriteBook = $result->fetch_assoc();

if (!$favoriteBook) {
    $favoriteBook = null;
}

$stmt->close();
?>