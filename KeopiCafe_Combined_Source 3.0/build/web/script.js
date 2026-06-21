
// Cover Page Functionality
const coverPage = document.getElementById('coverPage');
const enterSiteBtn = document.getElementById('enterSite');

enterSiteBtn.addEventListener('click', function(e) {
    e.preventDefault();
    coverPage.classList.add('hidden');
    setTimeout(() => {
        coverPage.style.display = 'none';
    }, 500);
});

// Cover page navigation dots
const coverDots = document.querySelectorAll('.cover-dot');
coverDots.forEach(dot => {
    dot.addEventListener('click', function() {
        const target = this.getAttribute('data-target');
        
        // Update active dot
        coverDots.forEach(d => d.classList.remove('active'));
        this.classList.add('active');
        
        // Navigate to the target page
        navigateToPage(target);
    });
});

// Mobile Menu Toggle
const mobileMenuBtn = document.getElementById('mobileMenuBtn');
const mainNav = document.getElementById('mainNav');

mobileMenuBtn.addEventListener('click', () => {
    mainNav.classList.toggle('active');
    mobileMenuBtn.innerHTML = mainNav.classList.contains('active') 
        ? '<i class="fas fa-times"></i>' 
        : '<i class="fas fa-bars"></i>';
});

// Page Navigation System
const navLinks = document.querySelectorAll('.nav-link');
const pageContents = document.querySelectorAll('.page-content');

function navigateToPage(pageId) {
    // Hide all pages
    pageContents.forEach(page => {
        page.classList.remove('active');
    });
    
    // Show the selected page
    const targetPage = document.getElementById(`${pageId}-page`);
    if (targetPage) {
        targetPage.classList.add('active');
    }
    
    // Update active nav link
    navLinks.forEach(link => {
        link.classList.remove('active');
        if (link.getAttribute('data-page') === pageId) {
            link.classList.add('active');
        }
    });
    
    // Close mobile menu if open
    mainNav.classList.remove('active');
    mobileMenuBtn.innerHTML = '<i class="fas fa-bars"></i>';
    
    // Scroll to top of page
    window.scrollTo(0, 0);
    
    // Update URL hash
    window.location.hash = pageId;
}

// Set up navigation links
navLinks.forEach(link => {
    link.addEventListener('click', function(e) {
        e.preventDefault();
        const pageId = this.getAttribute('data-page');
        if (pageId) {
            navigateToPage(pageId);
        }
    });
});

// Logo click returns to home
document.getElementById('siteLogo').addEventListener('click', function(e) {
    e.preventDefault();
    navigateToPage('home');
});

// Footer navigation links
document.querySelectorAll('.footer-links .nav-link').forEach(link => {
    link.addEventListener('click', function(e) {
        e.preventDefault();
        const pageId = this.getAttribute('data-page');
        navigateToPage(pageId);
    });
});

// Success Notification Functionality
function showSuccessNotification(message) {
    // Create notification element
    const notification = document.createElement('div');
    notification.className = 'success-notification';
    notification.innerHTML = `
        <div class="notification-content">
            <i class="fas fa-check-circle"></i>
            <p>${message}</p>
        </div>
    `;
    
    // Add styles to notification
    notification.style.cssText = `
        position: fixed;
        top: 20px;
        right: 20px;
        background: linear-gradient(135deg, #2d5016 0%, #3a7220 100%);
        color: white;
        padding: 20px 25px;
        border-radius: 10px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
        z-index: 3000;
        transform: translateX(120%);
        transition: transform 0.5s cubic-bezier(0.68, -0.55, 0.265, 1.55);
        max-width: 400px;
        border-left: 5px solid #c9a96e;
    `;
    
    // Add styles to notification content
    const notificationContent = notification.querySelector('.notification-content');
    notificationContent.style.cssText = `
        display: flex;
        align-items: center;
        gap: 15px;
    `;
    
    // Add styles to icon
    const icon = notification.querySelector('i');
    icon.style.cssText = `
        font-size: 2rem;
        color: #c9a96e;
    `;
    
    // Add styles to text
    const text = notification.querySelector('p');
    text.style.cssText = `
        margin: 0;
        font-size: 1rem;
        line-height: 1.5;
    `;
    
    // Add to document
    document.body.appendChild(notification);
    
    // Show notification
    setTimeout(() => {
        notification.style.transform = 'translateX(0)';
    }, 100);
    
    // Auto remove after 5 seconds
    setTimeout(() => {
        notification.style.transform = 'translateX(120%)';
        setTimeout(() => {
            if (notification.parentNode) {
                notification.parentNode.removeChild(notification);
            }
        }, 500);
    }, 5000);
    
    // Click to dismiss
    notification.addEventListener('click', () => {
        notification.style.transform = 'translateX(120%)';
        setTimeout(() => {
            if (notification.parentNode) {
                notification.parentNode.removeChild(notification);
            }
        }, 500);
    });
}

const pageParams = new URLSearchParams(window.location.search);
if (pageParams.get('reservationSuccess') === '1') {
    coverPage.classList.add('hidden');
    coverPage.style.display = 'none';
    showSuccessNotification('Your reservation request has been submitted successfully.');
}

// Reservation Modal Functionality
const reservationModal = document.getElementById('reservationModal');
const closeModalBtn = document.getElementById('closeModal');
const reservationButtons = document.querySelectorAll('.reservation-btn');
const navReservationBtn = document.getElementById('navReservationBtn');

// Open modal when any reservation button is clicked (including nav button)
reservationButtons.forEach(button => {
    button.addEventListener('click', function(e) {
        e.preventDefault();
        openReservationModal();
    });
});

// Nav reservation button event listener
navReservationBtn.addEventListener('click', function(e) {
    e.preventDefault();
    openReservationModal();
});

function openReservationModal() {
    reservationModal.classList.add('active');
    document.body.style.overflow = 'hidden';
}

function closeReservationModal() {
    reservationModal.classList.remove('active');
    document.body.style.overflow = 'auto';
}

closeModalBtn.addEventListener('click', closeReservationModal);

// Close modal when clicking outside the modal content
reservationModal.addEventListener('click', function(e) {
    if (e.target === reservationModal) {
        closeReservationModal();
    }
});

// Close modal with Escape key
document.addEventListener('keydown', function(e) {
    if (e.key === 'Escape' && reservationModal.classList.contains('active')) {
        closeReservationModal();
    }
});

// Form submission
const reservationForm = document.getElementById('reservationForm');
reservationForm.addEventListener('submit', function(e) {
    // Get form values
    const name = document.getElementById('name').value;
    const date = document.getElementById('date').value;
    const time = document.getElementById('time').value;
    const guests = document.getElementById('guests').value;
    const phone = document.getElementById('phone').value;
    const email = document.getElementById('email').value;
    const special = document.getElementById('special').value;
    
    // Format the date for display
    const formattedDate = new Date(date).toLocaleDateString('en-US', {
        weekday: 'long',
        year: 'numeric',
        month: 'long',
        day: 'numeric'
    });
    
    // Simple validation
    if (name && date && time && guests && phone && email) {
        // Format guest text
        const guestText = guests === "7+" ? "7 or more" : guests;
        const guestWord = guests === "1" ? "person" : "people";
        
        // Create success message
        let successMessage = `Thank you, ${name}! Your reservation for ${guestText} ${guestWord} on ${formattedDate} at ${time} has been confirmed.`;
        
        // Add special request note if provided
        if (special.trim()) {
            successMessage += ` We've noted your special request.`;
        }
        
        successMessage += ` A confirmation email has been sent to ${email}.`;
        
        // Show success notification
        showSuccessNotification(successMessage);
        
        // Log reservation details (in a real app, this would send to a server)
        console.log('New Reservation:', {
            name,
            date,
            time,
            guests,
            phone,
            email,
            special,
            timestamp: new Date().toISOString()
        });
        
    } else {
        e.preventDefault();
        // Show error notification for missing fields
        showSuccessNotification('Please fill in all required fields marked with *');
    }
});

// Set minimum date for reservation to today
const today = new Date().toISOString().split('T')[0];
document.getElementById('date').min = today;

// Set time constraints (example: open from 8 AM to 10 PM)
document.getElementById('time').min = "08:00";
document.getElementById('time').max = "22:00";

// Image Slider Functionality
const slides = document.querySelectorAll('.slider-slide');
const sliderDots = document.querySelectorAll('.slider-dot');
const prevSlideBtn = document.getElementById('prevSlide');
const nextSlideBtn = document.getElementById('nextSlide');
let currentSlide = 0;
let slideInterval;

// Initialize slider
function initSlider() {
    showSlide(currentSlide);
    startSlideTimer();
}

function showSlide(index) {
    // Hide all slides
    slides.forEach(slide => {
        slide.classList.remove('active');
    });
    
    // Remove active class from all dots
    sliderDots.forEach(dot => {
        dot.classList.remove('active');
    });
    
    // Show current slide and activate corresponding dot
    slides[index].classList.add('active');
    sliderDots[index].classList.add('active');
    currentSlide = index;
}

function nextSlide() {
    currentSlide = (currentSlide + 1) % slides.length;
    showSlide(currentSlide);
}

function prevSlide() {
    currentSlide = (currentSlide - 1 + slides.length) % slides.length;
    showSlide(currentSlide);
}

function startSlideTimer() {
    clearInterval(slideInterval);
    slideInterval = setInterval(nextSlide, 5000); // Change slide every 5 seconds
}

// Event listeners for slider controls
nextSlideBtn.addEventListener('click', () => {
    nextSlide();
    startSlideTimer();
});

prevSlideBtn.addEventListener('click', () => {
    prevSlide();
    startSlideTimer();
});

// Dot navigation
sliderDots.forEach((dot, index) => {
    dot.addEventListener('click', () => {
        showSlide(index);
        startSlideTimer();
    });
});

// Pause slider on hover
const sliderContainer = document.querySelector('.slider-container');
sliderContainer.addEventListener('mouseenter', () => {
    clearInterval(slideInterval);
});

sliderContainer.addEventListener('mouseleave', () => {
    startSlideTimer();
});

// Menu Filter Functionality
const filterButtons = document.querySelectorAll('.filter-btn');
const categorySelectButtons = document.querySelectorAll('.category-select');
const menuItems = document.querySelectorAll('.menu-item');

function filterMenuItems(filter) {
    filterButtons.forEach(btn => {
        btn.classList.toggle('active', btn.getAttribute('data-filter') === filter);
    });

    menuItems.forEach(item => {
        const category = (item.getAttribute('data-category') || '').toLowerCase();
        if (category === filter) {
            item.classList.add('active');
        } else {
            item.classList.remove('active');
        }
    });
}

filterButtons.forEach(button => {
    button.addEventListener('click', function() {
        filterMenuItems(this.getAttribute('data-filter'));
    });
});

categorySelectButtons.forEach(button => {
    button.addEventListener('click', function() {
        filterMenuItems(this.getAttribute('data-filter'));
    });
});

// Initialize page based on URL hash
function initializePage() {
    const hash = window.location.hash.substring(1);
    if (hash && document.getElementById(`${hash}-page`)) {
        navigateToPage(hash);
        // Hide cover page if navigating directly to a page
        coverPage.classList.add('hidden');
        setTimeout(() => {
            coverPage.style.display = 'none';
        }, 500);
    } else {
        navigateToPage('home');
    }
    
    // Initialize slider
    initSlider();
    
    // Check if there's a success parameter in URL (for demo purposes)
    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.get('reservation') === 'success') {
        setTimeout(() => {
            showSuccessNotification('Your reservation was successfully submitted! We look forward to serving you.');
        }, 1000);
    }
}

// Initialize the page
window.addEventListener('DOMContentLoaded', initializePage);
