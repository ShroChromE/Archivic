<?php
require_once '../actions/user/getBooks.php';
?>  
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Archivic - <?= !empty($_GET['search']) ? 'Search: ' . htmlspecialchars($_GET['search']) : 'Home' ?></title>
    <link rel="stylesheet" href="/style/home.css">
    <link rel="icon" href="/assets/images/favicon.ico" type="image/x-icon">
</head>
<body>
    <?php include 'header.php'?>
    <main>
        <div class="slideshow">
            <div class="slideshowContainer">
                <div class="slide">
                    <img src="/assets/images/banner/slide1.png" alt="Slide 1">
                </div>
                <div class="slide">
                    <img src="/assets/images/banner/slide2.png" alt="Slide 2">
                </div>
                <div class="slide">
                    <img src="/assets/images/banner/slide3.png" alt="Slide 3">
                </div>
            </div>
        </div>
        
        <?php if (!empty($_GET['search'])): ?>
            <div class="searchResults">
                <h2>Search Results for "<?= htmlspecialchars($_GET['search']) ?>"</h2>
                <p><?= count($books) ?> book(s) found</p>
            </div>
        <?php endif; ?>
        
        <div class="books">
            <?php if (count($books) > 0): ?>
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
                                <img src="/assets/images/main/favourite.png" alt="">
                            </div>
                        </div>
                        <div class="lowerText">
                            <p><?= $book['genre']?></p>
                        </div>
                    </div>
                <?php endforeach;?>
            <?php else: ?>
                <div class="noResults">
                    <h3>No books found</h3>
                    <p>Try searching with different keywords</p>
                </div>
            <?php endif; ?>
        </div>
    </main>
    <?php include 'footer.php'?>
    <script src="/script/home.js"></script>
</body>
</html>