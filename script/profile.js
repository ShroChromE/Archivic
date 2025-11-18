document.addEventListener('DOMContentLoaded', function() {
    const favouriteElements = document.querySelectorAll('.favourite');
    
    favouriteElements.forEach(favourite => {
        favourite.addEventListener('click', function() {
            const img = this.querySelector('img');
            const currentSrc = img.getAttribute('src');
            
            if (currentSrc.includes('favourite.png')) {
                img.src = '/assets/images/main/favourited.png';
                img.alt = 'Remove from favorites';
            } else {
                img.src = '/assets/images/main/favourite.png';
                img.alt = 'Add to favorites';
            }
        });
    });
});

function redirectToDetail(bookId) {
    window.location.href = `/page/detail.php?id=${bookId}`; 
}