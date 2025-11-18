<?php
require_once '../actions/user/getBook.php';
?>  
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Archivic - <?= $book['name'] ?> Details</title>
    <link rel="stylesheet" href="/style/detail.css">
    <link rel="icon" href="/assets/images/favicon.ico" type="image/x-icon"> 
</head>
<body> 
    <?php include 'header.php' ?>
    <main> 
        <div class="bookDetail">
            <div class="bookImage">
                <img src="<?= $book['image'] ?>" alt="<?= $book['name'] ?>" onerror="this.src='/assets/images/main/placeholderImage.png'">
            </div>
            <div class="bookDescriptions">
                <p><?= $book['name']?></p>
                <p><?= $book['author']?></p>
                <p><?= $book['genre']?></p>
                <p>Release Date: <?= $book['releaseDate']?></p>
                <p>Pages: <?= $book['pages']?></p>
                <p>Language: <?= $book['languange']?></p>
                <p>Synopsis: <?= $book['synopsis']?></p>
            </div>
        </div>
        <div class="bookBorrowing">
            <div class="availability">
                <img src="<?= $book['availability'] === 'Available' ? '/assets/images/main/availableIcon.png' : '/assets/images/main/borrowedIcon.png' ?>" alt="Availability">
                <p>- <?= $book['availability']?></p>
            </div>
            <div class="borrow" onclick="<?= $book['availability'] === 'Available' ? 'borrow()' : 'notify()' ?>">
                <p><?= $book['availability'] === 'Available' ? 'Borrow' : 'Notify' ?></p>
            </div>
        </div>
    </main>
    <?php include 'footer.php' ?>
    <script src="/script/detail.js"></script>
</body>
</html>