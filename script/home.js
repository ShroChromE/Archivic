let currentSlide = 0;
const slides = document.querySelectorAll('.slide');
let slideTimer;

function goToNextSlide() {
    slides[currentSlide].classList.remove('active');
    currentSlide = (currentSlide + 1) % slides.length;
    slides[currentSlide].classList.add('active');
}

function startSlideshow() {
    slideTimer = setInterval(goToNextSlide, 3000);
}

function redirectToDetail(bookId) {
    window.location.href = `/page/detail.php?id=${bookId}`; 
}

document.addEventListener('DOMContentLoaded', function() {
    if (slides.length > 0) {
        slides[0].classList.add('active');
        startSlideshow();
        
        document.querySelector('.slideshowContainer').addEventListener('click', function() {
            clearInterval(slideTimer);
            goToNextSlide();
            startSlideshow();
        });
    }
});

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