<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="/style/header.css">
</head>
<body>
    <header>
        <div class="navbar">
            <div class="navbarLogo" onclick="redirectToHome()">
                <img src="/assets/images/header/logo.png" alt="">
            </div>
            <form method="GET" action="/page/home.php" class="search">
                <div class="searchBar">
                    <input type="text" name="search" placeholder="Search..." value="<?= isset($_GET['search']) ? htmlspecialchars($_GET['search']) : '' ?>">
                </div>
                <div class="searchButton">
                    <button type="submit">
                        <img src="/assets/images/header/search.png" alt="Search">
                    </button>
                </div>
            </form>
            <div class="navbarProfile">
                <button>
                    <img src="/assets/images/header/profile.png" alt="" onclick="redirectToProfile()">
                </button>
            </div>
        </div>
    </header>
    <script src="/script/header.js"></script>
</body>
</html>