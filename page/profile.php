<?php
require_once '../actions/user/getBooks.php';
require_once '../actions/user/getFavoriteBook.php';
?>  
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Archivic - Profile</title>
    <link rel="stylesheet" href="/style/profile.css">
    <link rel="icon" href="/assets/images/favicon.ico" type="image/x-icon"> 
</head>
<body>
    <?php include 'header.php' ?>
    <main>
        <div class="leftProfile">
            <img src="/assets/images/main/owlpfp.jpg" alt="">
            <div class="username">
                <h3>ShroChromE</h3>
                <p>owenchristian973@gmail.com</p>
            </div>
            <div class="activity">
                <p>Contact : 085211151033</p>
                <p>Borrowed : 67 Books</p>
                <p>Donated : 61 Books</p>
            </div>
            <div class="favoriteBook">
                <h2>Favorite Book</h2>
                <div class="bookFavorite">
                    <?php if ($favoriteBook): ?>
                        <div class="bookImageFavorite">
                            <img src="<?= $favoriteBook['image'] ?>" alt="<?= $favoriteBook['name'] ?>" onerror="this.src='/assets/images/main/placeholderImage.png'">
                        </div>
                        <div class="upperFavorite">
                            <div class="upperTextFavorite">
                                <p><?= $favoriteBook['name']?></p>
                                <p><?= $favoriteBook['author']?></p>
                            </div>
                        </div>
                        <div class="lowerTextFavorite">
                            <p><?= $favoriteBook['genre']?></p>
                        </div>
                    <?php else: ?>
                        <p>User has not picked their favorite book</p>
                    <?php endif; ?>
                </div>
            </div>
        </div>
        <div class="likedBook">
            <h2>Liked Book</h2>
            <div class="books">
            <?php foreach($books as $index => $book):?>
                <div class="book" onclick="redirectToDetail(<?= $book['id'] ?>)">
                    <div class="bookImage">
                        <img src="<?= $book['image'] ?>" alt="<?= $book['name'] ?>" onerror="this.src='/assets/images/main/placeholderImage.png'">
                    </div>
                    <div class="upper">
                        <div class="upperText">
                            <p><?= $book['name']?></p>
                            <p><?= $book['author']?></p>
                        </div>
                        <div class="favourite" onclick="event.stopPropagation()">
                            <img src="/assets/images/main/favourited.png" alt="">
                        </div>
                    </div>
                    <div class="lowerText">
                        <p><?= $book['genre']?></p>
                    </div>
                </div>
            <?php endforeach;?>
        </div>
        </div>
    </main>
    <?php include 'footer.php' ?>
    <script src="/script/profile.js"></script>
</body>
</html>