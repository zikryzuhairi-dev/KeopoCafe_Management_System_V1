<%-- 
    Document   : index
    Created on : 11 Jun 2026, 12:10:37 am
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Keopi Cafe: Luxury Dining & Reservation</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@400;700&family=Montserrat:wght@300;400;500&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <!-- Cover Page -->
    <div class="cover-page" id="coverPage">
        <div class="container">
            <div class="cover-logo">Keopi<span>Cafe</span></div>
            <h2 class="cover-title">Luxury Dining & Reservation</h2>
            <p class="cover-description">Experience Parisian elegance in the heart of the city. An exquisite blend of fine dining, artisanal coffee, and unforgettable ambiance.</p>
            <a href="#" class="btn" id="enterSite">Explore Our World</a>
            
            <div class="cover-nav-dots">
                <div class="cover-dot active" data-target="home"></div>
                <div class="cover-dot" data-target="history"></div>
                <div class="cover-dot" data-target="gallery"></div>
            </div>
        </div>
    </div>
    
    <!-- Reservation Modal -->
    <div class="modal-overlay" id="reservationModal">
        <div class="modal-container">
            <div class="modal-header">
                <h2>Book Your Table</h2>
                <button class="close-modal" id="closeModal">&times;</button>
            </div>
            
            <form id="reservationForm" action="reservation-management?action=insert" method="post">
                <input type="hidden" name="source" value="public">
                <div class="form-group">
                    <label for="name">Full Name *</label>
                    <input type="text" id="name" name="customerName" class="form-control" required placeholder="Enter your full name">
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="date">Date *</label>
                        <input type="date" id="date" name="resDate" class="form-control" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="time">Time *</label>
                        <input type="time" id="time" name="resTime" class="form-control" required>
                    </div>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="guests">Number of Guests *</label>
                        <select id="guests" name="numGuests" class="form-control" required>
                            <option value="">Select</option>
                            <option value="1">1 Person</option>
                            <option value="2">2 People</option>
                            <option value="3">3 People</option>
                            <option value="4">4 People</option>
                            <option value="5">5 People</option>
                            <option value="6">6 People</option>
                            <option value="7">7+ People</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="phone">Phone Number *</label>
                        <input type="tel" id="phone" name="phone" class="form-control" required placeholder="Enter your phone number">
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="email">Email Address *</label>
                    <input type="email" id="email" name="email" class="form-control" required placeholder="Enter your email">
                </div>
                
                <div class="form-group">
                    <label for="special">Special Requests</label>
                    <textarea id="special" name="special" class="form-control" rows="3" placeholder="Any special requests or occasions?"></textarea>
                </div>
                
                <button type="submit" class="btn submit-btn">Submit Reservation</button>
            </form>
        </div>
    </div>
    
    <!-- Header with Updated Navigation -->
    <header>
        <div class="container header-container">
            <a href="#home" class="logo" id="siteLogo">Keopi<span>Cafe</span></a>
            
            <button class="mobile-menu-btn" id="mobileMenuBtn">
                <i class="fas fa-bars"></i>
            </button>
            
            <nav>
                <ul id="mainNav">
                    <li><a href="#home" class="nav-link active" data-page="home">Home</a></li>
                    <li><a href="#history" class="nav-link" data-page="history">Our History</a></li>
                    <li><a href="#menu" class="nav-link" data-page="menu">Menu</a></li>
                    <li><a href="#gallery" class="nav-link" data-page="gallery">Gallery</a></li>
                    <li><a href="#about" class="nav-link" data-page="about">About Us</a></li>
                    <li><a href="login.jsp" class="admin-btn">Admin Login</a></li>
                    <li><a href="join-rewards.jsp" class="admin-btn">Join Rewards</a></li>
                    <li><button class="nav-btn" id="navReservationBtn">Reservations</button></li>
                </ul>
            </nav>
        </div>
    </header>
    
    <!-- Main Content Area -->
    <main id="mainContent">
        <!-- Home Page -->
        <section class="page-content active" id="home-page">
            <div class="home-hero">
                <!-- Image Slider -->
                <div class="slider-container">
                    <div class="slider-slide active" style="background-image: url('https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80');"></div>
                    <div class="slider-slide" style="background-image: url('https://images.unsplash.com/photo-1414235077428-338989a2e8c0?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80');"></div>
                    <div class="slider-slide" style="background-image: url('https://images.unsplash.com/photo-1559925393-8be0ec4767c8?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80');"></div>
                    <div class="slider-slide" style="background-image: url('https://images.unsplash.com/photo-1578474846511-04ba529f0b88?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80');"></div>
                </div>
                
                <!-- Slider Controls -->
                <button class="slider-arrow prev" id="prevSlide">
                    <i class="fas fa-chevron-left"></i>
                </button>
                <button class="slider-arrow next" id="nextSlide">
                    <i class="fas fa-chevron-right"></i>
                </button>
                
                <div class="container">
                    <div class="hero-content">
                        <h1>An Exquisite Parisian Experience</h1>
                        <p>Step into a world where culinary artistry meets timeless elegance. Keopi Cafe offers a curated dining experience inspired by the charm of Parisian cafes with a modern luxury twist.</p>
                        <button class="btn reservation-btn" id="heroReservationBtn">Reserve Your Table</button>
                    </div>
                    
                    <div class="slider-controls">
                        <div class="slider-dots">
                            <div class="slider-dot active" data-slide="0"></div>
                            <div class="slider-dot" data-slide="1"></div>
                            <div class="slider-dot" data-slide="2"></div>
                            <div class="slider-dot" data-slide="3"></div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Updated Awards Section -->
            <div class="awards-section">
                <div class="container">
                    <h2 class="section-title">Awards & Recognition</h2>
                    <div class="awards-container">
                        <div class="awards-row">
                            <div class="award-item">
                                <div class="award-icon"><i class="fas fa-award"></i></div>
                                <h3>Best Fine Dining 2024</h3>
                                <p>Luxury Hospitality Awards</p>
                                <div class="award-year">2024</div>
                            </div>
                            <div class="award-item">
                                <div class="award-icon"><i class="fas fa-star"></i></div>
                                <h3>5-Star Excellence Award</h3>
                                <p>Gourmet Society</p>
                                <div class="award-year">2023</div>
                            </div>
                            <div class="award-item">
                                <div class="award-icon"><i class="fas fa-crown"></i></div>
                                <h3>Excellence in Service</h3>
                                <p>Parisian Culinary Institute</p>
                                <div class="award-year">2023</div>
                            </div>
                        </div>
                        <div class="awards-row">
                            <div class="award-item">
                                <div class="award-icon"><i class="fas fa-utensils"></i></div>
                                <h3>Top Café Malaysia</h3>
                                <p>Food & Travel Magazine</p>
                                <div class="award-year">2022</div>
                            </div>
                            <div class="award-item">
                                <div class="award-icon"><i class="fas fa-wine-glass-alt"></i></div>
                                <h3>Best Wine Selection</h3>
                                <p>KL Wine Society</p>
                                <div class="award-year">2022</div>
                            </div>
                            <div class="award-item">
                                <div class="award-icon"><i class="fas fa-heart"></i></div>
                                <h3>Customer Choice Award</h3>
                                <p>Hospitality Excellence</p>
                                <div class="award-year">2021</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        
        <!-- Our History Page -->
        <section class="page-content" id="history-page">
            <div class="history-page">
                <div class="container">
                    <div class="history-content">
                        <div class="history-text">
                            <h2>Our History</h2>
                            <p>Founded in 2018 by renowned chef Élodie Laurent, Keopi Cafe began as a vision to bring authentic Parisian café culture to the heart of the city. With a passion for both exceptional coffee and fine dining, Chef Laurent sought to create a space where these two worlds could harmoniously coexist.</p>
                            <p>Our journey started in a small corner bistro, where word quickly spread about our meticulously crafted pastries and artisanal coffee blends. Within two years, Keopi Cafe expanded to its current luxurious location, attracting discerning patrons who appreciate the finer things in life.</p>
                            <p>Today, Keopi Cafe stands as a testament to our commitment to excellence, receiving numerous accolades including the "Best Fine Dining Experience" award in 2024. We continue to honor our Parisian roots while innovating to provide our guests with unforgettable culinary moments.</p>
                        </div>
                        <div class="history-image">
                            <img src="https://images.unsplash.com/photo-1511984804822-e16ba72f5840?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80" alt="Keopi Cafe History">
                        </div>
                    </div>
                </div>
            </div>
        </section>
        
        <!-- Menu Page -->
        <section class="page-content" id="menu-page">
            <div class="menu-page">
                <div class="container">
                    <div class="menu-hero">
                        <h2>Our Menu</h2>
                        <p>Indulge in our carefully curated selection of artisanal dishes and beverages</p>
                    </div>
                    
                    <div class="menu-categories">
                        <div class="menu-category">
                            <img src="https://images.unsplash.com/photo-1499636136210-6f4ee915583e?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80" alt="Food Menu" class="category-image">
                            <div class="category-overlay">
                                <h3 class="category-title">Food</h3>
                                <a href="#menu-items" class="btn category-select" data-filter="food">View Selection</a>
                            </div>
                        </div>
                        <div class="menu-category">
                            <img src="https://images.unsplash.com/photo-1461023058943-07fcbe16d735?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80" alt="Drinks Menu" class="category-image">
                            <div class="category-overlay">
                                <h3 class="category-title">Drinks</h3>
                                <a href="#menu-items" class="btn category-select" data-filter="drinks">View Selection</a>
                            </div>
                        </div>
                    </div>
                    
                    <div class="menu-items-section" id="menu-items">
                        <h2 class="section-title">À La Carte</h2>
                        
                        <div class="menu-filters">
                            <button class="filter-btn active" data-filter="food">Food</button>
                            <button class="filter-btn" data-filter="drinks">Drinks</button>
                        </div>
                        
                        <div class="menu-grid">
                            <c:forEach var="item" items="${listMenu}">
                                <c:set var="itemCategory" value="${fn:toLowerCase(item.category)}" />
                                <div class="menu-item animate-on-scroll ${itemCategory == 'food' ? 'active' : ''}" data-category="${itemCategory}">
                                    <div class="menu-item-info">
                                        <div class="menu-item-header">
                                            <h3><c:out value="${item.name}" /></h3>
                                            <span class="price">RM <c:out value="${item.price}" /></span>
                                        </div>
                                        <p style="color: var(--accent-gold); text-transform: uppercase; font-size: 0.78rem; letter-spacing: 1px; margin-bottom: 8px;"><c:out value="${item.category}" /></p>
                                        <p class="menu-item-description"><c:out value="${item.description}" /></p>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        
        <!-- Gallery Page -->
        <section class="page-content" id="gallery-page">
            <div class="gallery-page">
                <div class="container">
                    <h2 class="section-title">Gallery</h2>
                    <p style="text-align: center; margin-bottom: 40px; color: var(--text-gray);">A glimpse into the Keopi Cafe experience</p>
                    
                    <div class="gallery-grid">
                        <div class="gallery-item">
                            <img src="https://images.unsplash.com/photo-1554118811-1e0d58224f24?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80" alt="Cafe Interior">
                        </div>
                        <div class="gallery-item">
                            <img src="https://images.unsplash.com/photo-1578662996442-48f60103fc96?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80" alt="Coffee Art">
                        </div>
                        <div class="gallery-item">
                            <img src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?ixlib=rb-4.0.3&auto=format&fit=crop&w=2070&q=80" alt="Gourmet Dish">
                        </div>
                    </div>
                    
                    <div class="testimonials">
                        <h2>Special Guests</h2>
                        <p class="testimonial-text">"Keopi Cafe offers an unparalleled dining experience. The attention to detail, from the ambiance to the exquisite dishes, truly transports you to a Parisian paradise. An absolute must-visit for connoisseurs of fine dining."</p>
                        <p class="testimonial-author">- Chef Antoine Dubois, Michelin Star Chef</p>
                    </div>
                </div>
            </div>
        </section>
        
        <!-- About Us Page - UPDATED with Map -->
        <section class="page-content" id="about-page">
            <div class="about-page">
                <div class="container">
                    <h2 class="section-title">About Us</h2>
                    
                    <div class="about-content">
                        <div class="contact-info">
                            <h2>Location, Hours & Contact</h2>
                            
                            <div class="info-item">
                                <div class="info-icon"><i class="fas fa-map-marker-alt"></i></div>
                                <div class="info-text">
                                    <h4>Address</h4>
                                    <p>No. 12, Jalan Parisien,<br>50450 Kuala Lumpur, Malaysia</p>
                                </div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-icon"><i class="fas fa-clock"></i></div>
                                <div class="info-text">
                                    <h4>Opening Hours</h4>
                                    <p>Monday - Friday: 8:00 AM - 11:00 PM<br>Saturday - Sunday: 9:00 AM - 12:00 AM</p>
                                </div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-icon"><i class="fas fa-phone"></i></div>
                                <div class="info-text">
                                    <h4>Contact</h4>
                                    <p>Phone: +603 1234 5678<br>Email: <a href="mailto:reservations@keopicafe.com">reservations@keopicafe.com</a></p>
                                </div>
                            </div>
                            
                            <div class="info-item">
                                <div class="info-icon"><i class="fas fa-user-tie"></i></div>
                                <div class="info-text">
                                    <h4>Dress Code</h4>
                                    <p>Smart Casual. We kindly request no sportswear or flip-flops.</p>
                                </div>
                            </div>
                        </div>
                        
                        <div class="map-container">
                            <h3>Find Us Here</h3>
                            <iframe 
                                src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3983.729420409974!2d101.68450907455317!3d3.139106852684324!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x31cc37d12d669c1f%3A0x9e3afdd17c8a7646!2sKLCC%2C%20Kuala%20Lumpur%2C%20Federal%20Territory%20of%20Kuala%20Lumpur%2C%20Malaysia!5e0!3m2!1sen!2smy!4v1700000000000!5m2!1sen!2smy" 
                                class="map-iframe"
                                allowfullscreen="" 
                                loading="lazy" 
                                referrerpolicy="no-referrer-when-downgrade">
                            </iframe>
                        </div>
                    </div>
                    
                    <div class="action-buttons" style="margin-top: 40px;">
                        <h3 style="margin-bottom: 20px; text-align: center;">Quick Actions</h3>
                        
                        <div class="map-buttons">
                            <a href="https://www.waze.com/ul?ll=3.1390,101.6869&navigate=yes" target="_blank" class="btn btn-secondary" style="flex: 1;">
                                <i class="fab fa-waze"></i> Waze
                            </a>
                            <a href="https://maps.google.com/?q=Keopi+Cafe+Kuala+Lumpur" target="_blank" class="btn btn-secondary" style="flex: 1;">
                                <i class="fas fa-map-marked-alt"></i> Google Maps
                            </a>
                        </div>
                        
                        <button class="btn reservation-btn" style="text-align: center; padding: 15px; font-size: 1.1rem; margin-top: 20px;">MAKE A RESERVATION</button>
                    </div>
                </div>
            </div>
        </section>
        
        <!-- Footer -->
        <footer>
            <div class="container">
                <div class="footer-content">
                    <div class="footer-column">
                        <h3>Keopi Cafe</h3>
                        <p>Experience Parisian elegance in the heart of Kuala Lumpur. A luxurious cafe offering fine dining, artisanal coffee, and an unforgettable ambiance.</p>
                        <div class="social-links">
                            <a href="#" class="social-icon"><i class="fab fa-facebook-f"></i></a>
                            <a href="#" class="social-icon"><i class="fab fa-instagram"></i></a>
                            <a href="#" class="social-icon"><i class="fab fa-twitter"></i></a>
                            <a href="#" class="social-icon"><i class="fab fa-tripadvisor"></i></a>
                        </div>
                    </div>
                    
                    <div class="footer-column">
                        <h3>Quick Links</h3>
                        <ul class="footer-links">
                            <li><a href="#home" class="nav-link" data-page="home">Home</a></li>
                            <li><a href="#history" class="nav-link" data-page="history">Our History</a></li>
                            <li><a href="#menu" class="nav-link" data-page="menu">Menu</a></li>
                            <li><a href="#gallery" class="nav-link" data-page="gallery">Gallery</a></li>
                            <li><a href="#about" class="nav-link" data-page="about">About Us</a></li>
                        </ul>
                    </div>
                    
                    <div class="footer-column">
                        <h3>Contact Info</h3>
                        <ul class="footer-links">
                            <li><i class="fas fa-map-marker-alt" style="margin-right: 10px; color: var(--accent-gold);"></i> No. 12, Jalan Parisien, KL</li>
                            <li><i class="fas fa-phone" style="margin-right: 10px; color: var(--accent-gold);"></i> +603 1234 5678</li>
                            <li><i class="fas fa-envelope" style="margin-right: 10px; color: var(--accent-gold);"></i> reservations@keopicafe.com</li>
                        </ul>
                    </div>
                </div>
                
                <div class="copyright">
                    <p>&copy; 2025 Keopi Cafe. All rights reserved. | CSF3423 Web-based Interface Design Project</p>
                </div>
            </div>
        </footer>
    </main>
    
    <script src="script.js"></script>
</body>
</html>
