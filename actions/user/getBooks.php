<?php
require_once '../config/db-connection.php';

$books = [];
$search = isset($_GET['search']) ? trim($_GET['search']) : '';

if (!empty($search)) {
    // Search in books by name, author, or genre
    $searchTerm = "%$search%";
    $query = "SELECT * FROM books WHERE name LIKE ? OR author LIKE ? OR genre LIKE ?";
    $statement = $connection->prepare($query);
    $statement->bind_param("sss", $searchTerm, $searchTerm, $searchTerm);
    $statement->execute();
    $result = $statement->get_result();
} else {
    // Get all books if no search
    $query = "SELECT * FROM books";
    $statement = $connection->prepare($query);
    $statement->execute();
    $result = $statement->get_result();
}

while($book = $result->fetch_assoc()) {
    $books[] = $book;
}
?>