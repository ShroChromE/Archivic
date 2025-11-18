<?php
    $host = "localhost";
    $username = "root";
    $password = "";
    $database = "archivic";

    $connection = mysqli_connect($host, $username, $password, $database);

    if (!$connection) {
        die('Error; ' . mysqli_connect_error());
    }
?>