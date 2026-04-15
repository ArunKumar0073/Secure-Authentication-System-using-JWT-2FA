<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.auth.util.JwtUtil" %>
<%
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);

    // JWT check — agar token nahi hai toh login pe bhejo
    String jwtToken = null;
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie c : cookies) {
            if ("jwt_token".equals(c.getName())) {
                jwtToken = c.getValue();
                break;
            }
        }
    }

    String loggedUser = (jwtToken != null) ? JwtUtil.validateToken(jwtToken) : null;
    if (loggedUser == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Indris Home</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
  <style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}
body {
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  background-color: #ffffff;
  overflow-x: hidden;
}
.navbar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 5%;
  background-color: #fff;
  position: relative;
  z-index: 100;
  box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
  height: 70px;
}
.logo h2 {
  font-weight: 700;
  font-size: 28px;
  color: #222;
  margin: 0;
  font-style: oblique;
}
.nav-links {
  display: flex;
  gap: 30px;
}
.nav-links a {
  text-decoration: none;
  color: #222;
  font-size: 16px;
  font-weight: 500;
  transition: color 0.3s ease;
  position: relative;
}
.nav-links a:hover {
  color: #888;
}
.nav-links a::after {
  content: "";
  position: absolute;
  bottom: -3px;
  left: 0;
  width: 0%;
  height: 2px;
  background-color: #4285f4;
  transition: width 0.3s ease;
}
.nav-links a:hover::after {
  width: 100%;
}
.dropdown {
  position: relative;
}
.dropdown-content {
  position: absolute;
  top: 120%;
  left: 0;
  background-color: #fff;
  min-width: 200px;
  box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
  border-radius: 5px;
  display: none;
  flex-direction: column;
  opacity: 0;
  transform: translateY(10px);
  transition: all 0.3s ease;
  z-index: 1000;
}
.dropdown:hover .dropdown-content {
  display: flex;
  opacity: 1;
  transform: translateY(0);
}
.dropdown-content a {
  padding: 10px 15px;
  color: black;
  text-decoration: none;
  transition: all 0.3s ease;
}
.dropdown-content a:hover {
  background-color: #f5f5f5;
  color: #4285f4;
}
.user-dropdown {
  position: relative;
  cursor: pointer;
  font-size: 22px;
  z-index: 200;
  color: #000;
}
.user-menu {
  display: none;
  position: absolute;
  right: 0;
  top: 120%;
  background-color: #fff;
  width: 200px;
  box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
  border-radius: 5px;
  flex-direction: column;
  opacity: 0;
  transform: translateY(10px);
  transition: all 0.3s ease;
  z-index: 1000;
}
.user-dropdown.active .user-menu {
  display: flex;
  opacity: 1;
  transform: translateY(0);
}
.user-menu a {
  padding: 10px 15px;
  color: black;
  text-decoration: none;
  font-size: 14px;
}
.user-menu a:hover {
  background-color: #f5f5f5;
  color: #4285f4;
}
/* Logged in user name */
.user-info {
  padding: 10px 15px;
  font-size: 13px;
  color: #555;
  border-bottom: 1px solid #eee;
  font-weight: 600;
}
.logout-link {
  color: #e53e3e !important;
}
.logout-link:hover {
  background-color: #fff5f5 !important;
  color: #c53030 !important;
}
.menu-toggle {
  display: none;
  flex-direction: column;
  justify-content: space-between;
  cursor: pointer;
  width: 28px;
  height: 20px;
  z-index: 200;
}
.menu-toggle span {
  height: 3px;
  width: 100%;
  background-color: #000;
  border-radius: 2px;
  transition: all 0.4s ease;
}
.slide img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}
.slider-dots {
  position: absolute;
  bottom: 20px;
  left: 50%;
  transform: translateX(-50%);
  display: flex;
  gap: 12px;
}
.dot {
  width: 12px;
  height: 12px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.6);
  cursor: pointer;
  border: 2px solid white;
}
.dot.active {
  background: white;
}
.header-section {
  text-align: center;
  padding: 40px 20px;
}
.header-section h4.pre {
  padding: 8px 10px;
  background: #B4ADAD;
  border-radius: 6px;
  display: inline-block;
  margin-bottom: 15px;
}
.header-section h2 {
  font-size: 28px;
  margin-bottom: 10px;
}
.header-section p {
  max-width: 550px;
  margin: 0 auto;
  font-size: 14px;
  color: #555;
}
.featured-collection {
  display: flex;
  justify-content: center;
  padding: 30px;
}
.featured-box {
  position: relative;
  width: 80%;
  height: 400px;
  border-radius: 10px;
  overflow: hidden;
  box-shadow: 0 4px 10px rgba(0, 0, 0, 0.3);
}
.featured-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}
.featured-text {
  position: absolute;
  top: 40px;
  left: 40px;
  color: white;
}
.explore-btn {
  position: absolute;
  top: 20px;
  right: 20px;
  padding: 8px 16px;
  border: none;
  border-radius: 6px;
  background: rgba(255, 255, 255, 0.8);
  cursor: pointer;
}
.cards-section {
  display: flex;
  justify-content: center;
  flex-wrap: wrap;
  gap: 25px;
  padding: 30px 10px;
}
.card {
  background: #ddd;
  width: 250px;
  padding: 15px;
  border-radius: 8px;
  text-align: center;
}
.card img {
  width: 100%;
  height: 180px;
  object-fit: cover;
  border-radius: 6px;
  margin-bottom: 10px;
}
.view-all-container {
  text-align: center;
  margin-bottom: 30px;
}
.view-all-btn {
  padding: 10px 20px;
  background: #B4ADAD;
  color: black;
  border-radius: 6px;
  text-decoration: none;
  font-weight: 500;
}
.subscribe-section {
  text-align: center;
  padding: 40px 20px;
}
.subscribe-box {
  display: flex;
  justify-content: center;
  flex-wrap: wrap;
  gap: 10px;
}
.subscribe-box input {
  padding: 10px;
  width: 250px;
  border: 1px solid #ccc;
  border-radius: 10px;
}
.subscribe-box a {
  padding: 10px 20px;
  background: #000;
  color: #fff;
  border-radius: 10px;
  text-decoration: none;
}
footer {
  background: #f1f1f1;
  padding: 40px 28px;
  border-top: 1px solid rgba(0,0,0,0.05);
}
.footer-container {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 30px;
}
.footer-links {
  margin-left: 50px;
}
.footer-links h4,
.footer-contact h4,
.footer-social h4 {
  margin-bottom: 12px;
  color: #222;
  font-size: 16px;
}
.footer-links ul,
.footer-contact ul {
  list-style: none;
  padding: 0;
  margin: 0;
}
.footer-links ul li,
.footer-contact ul li {
  margin-bottom: 8px;
}
.footer-links a {
  text-decoration: none;
  color: #333;
  font-size: 14px;
}
.footer-links a:hover {
  color: #1f6feb;
}
.social-icons {
  display: flex;
  gap: 12px;
  font-size: 20px;
}
.footer-bottom {
  margin-top: 30px;
  text-align: center;
  border-top: 1px solid rgba(0,0,0,0.07);
  padding-top: 14px;
}
.footer-bottom p {
  margin: 0;
  color: #555;
  font-size: 14px;
}
@media (max-width: 960px) {
  .footer-container { grid-template-columns: repeat(2, 1fr); }
  .footer-links { margin-right: 50px; }
}
@media (max-width: 600px) {
  .footer-container { grid-template-columns: 1fr; text-align: center; }
  .social-icons { justify-content: center; }
}
@media (max-width: 1024px) {
  .navbar { flex-wrap: wrap; }
  .featured-box { height: 300px; }
  .card { width: 220px; }
}
@media (max-width: 768px) {
  .navbar { justify-content: center; padding: 10px 20px; }
  .logo { position: absolute; left: 50%; transform: translateX(-50%); }
  .menu-toggle { display: flex; position: absolute; left: 20px; top: 20px; }
  .user-dropdown { position: absolute; right: 20px; top: 20px; }
  .nav-links {
    position: fixed; top: 0; right: -100%; width: 60%; height: 420px;
    background-color: white; flex-direction: column; justify-content: center;
    align-items: center; gap: 25px; transition: 0.4s ease;
  }
  .nav-links.active { right: 0; }
  .nav-links a { color: black; font-size: 17px; font-weight: 600; }
  .menu-toggle.active span:nth-child(1) { transform: rotate(45deg) translate(5px, 5px); }
  .menu-toggle.active span:nth-child(2) { opacity: 0; }
  .menu-toggle.active span:nth-child(3) { transform: rotate(-45deg) translate(5px, -5px); }
  .cards-section { flex-direction: column; align-items: center; }
  .card { width: 85%; }
  .subscribe-box { flex-direction: column; }
  .subscribe-box input { width: 100%; }
}
@media (max-width: 480px) {
  .header-section h2 { font-size: 22px; }
  .card img { height: 160px; }
  .featured-text { font-size: 12px; position: absolute; left: 5px; top: 235px; }
  .explore-btn { font-size: 12px; padding: 6px 12px; margin-right: -10px; }
}
.slider-container {
  width: 100%;
  max-width: 100%;
  overflow: hidden;
  position: relative;
  box-sizing: border-box;
}
.slider-track {
  display: flex;
  transition: transform 0.5s ease-in-out;
  width: 100%;
}
.slide {
  flex: 0 0 100%;
  box-sizing: border-box;
}
.slide img {
  width: 100%;
  height: auto;
  display: block;
  object-fit: cover;
}
.slider-dots {
  display: flex;
  justify-content: center;
  margin-top: 10px;
}
.dot {
  width: 12px;
  height: 12px;
  margin: 0 5px;
  background-color: #ccc;
  border-radius: 50%;
  cursor: pointer;
  transition: background-color 0.3s ease;
}
.dot.active { background-color: #333; }
@media (min-width: 768px) {
  .slider-container { max-width: 900px; margin: 0 auto; }
}
@media (max-width: 768px) {
  .slide img { object-fit: contain; }
}
  </style>
</head>
<body><br>

  <!-- Navbar -->
  <div class="navbar">
    <div class="logo"><h2>Indris</h2></div>

    <div class="menu-toggle" id="mobile-menu">
      <span></span><span></span><span></span>
    </div>

    <div class="nav-links" id="nav-links">
      <a href="dashboard">HOME</a>
      <a href="collection.jsp">COLLECTIONS</a>
      <a href="work.html">WORK</a>
      <a href="service.html">SERVICES</a>
      <a href="aboutus.html">ABOUT</a>
      <a href="#footer">CONTACT</a>
    </div>

    <!-- User dropdown — ab logout bhi hai -->
    <div class="user-dropdown" id="user-dropdown">
      <i class="fas fa-user"></i>
      <div class="user-menu">
        <!-- Logged in user ka naam dikhao -->
        <div class="user-info">Hi, <%= loggedUser %></div>
        <a href="#">My Account</a>
        <a href="<%= request.getContextPath() %>/logout" class="logout-link">
          <i class="fas fa-sign-out-alt" style="margin-right:6px;"></i>Logout
        </a>
      </div>
    </div>
  </div>

  <!-- Navbar JS -->
  <script>
    const menuToggle = document.getElementById("mobile-menu");
    const navLinks   = document.getElementById("nav-links");
    const userDropdown = document.getElementById("user-dropdown");

    menuToggle.addEventListener("click", () => {
      navLinks.classList.toggle("active");
      menuToggle.classList.toggle("active");
    });

    userDropdown.addEventListener("click", () => {
      userDropdown.classList.toggle("active");
    });

    document.addEventListener("click", (e) => {
      if (!navLinks.contains(e.target) && !menuToggle.contains(e.target)) {
        navLinks.classList.remove("active");
        menuToggle.classList.remove("active");
      }
    });
  </script>

  <!-- Slider -->
  <div class="slider-container">
    <div class="slider-container">
      <div class="slider-track" id="sliderTrack">
        <div class="slide"><img src="images/1.jpg"       alt="Slide 1"></div>
        <div class="slide"><img src="images/2.jpg"       alt="Slide 2"></div>
        <div class="slide"><img src="images3.png"        alt="Slide 3"></div>
        <div class="slide"><img src="images/4.jpg"       alt="Slide 4"></div>
        <div class="slide"><img src="images/5.png"       alt="Slide 5"></div>
      </div>
      <div class="slider-dots" id="sliderDots">
        <div class="dot active" data-index="0"></div>
        <div class="dot" data-index="1"></div>
        <div class="dot" data-index="2"></div>
        <div class="dot" data-index="3"></div>
        <div class="dot" data-index="4"></div>
      </div>
    </div>
  </div>

  <!-- Header -->
  <section class="header-section">
    <h4 class="pre">Premimum Collection</h4>
    <h2>Signature Design Collections</h2>
    <p>Each collection represents the pinnacle of craftsmanship and design excellence, carefully curated for the most discerning clients.</p>
  </section>

  <!-- Featured Collection -->
  <section class="featured-collection">
    <div class="featured-box">
      <img src="images/5.png" alt="Featured Image" class="featured-img">
      <a href="https://www.behance.net/gallery/224557489/Empowering-Independent-Eating-for-Paralysis-Patients">
        <button class="explore-btn">Collection →</button>
      </a>
      <div class="featured-text">
        <h4>Featured Collection</h4>
        <h2>
          <a href="https://www.behance.net/gallery/224557489/Empowering-Independent-Eating-for-Paralysis-Patients"
             style="color: white;">Executive Suites</a>
        </h2>
        <p>Premium living room collections</p>
      </div>
    </div>
  </section>

  <!-- Cards -->
  <section class="cards-section">
    <div class="card">
      <img src="images/nivara.png" alt="NIVARA">
      <h3>NIVARA</h3>
      <p>Modern Living Spaces</p>
    </div>
    <div class="card">
      <img src="images/qubo.png" alt="Qubo">
      <h3>Qubo</h3>
      <p>Study Light</p>
    </div>
    <div class="card">
      <img src="images/neuro bit.png" alt="Neuro Bite">
      <h3>Neuro Bite</h3>
      <p>Independent Eating For Paralysis Patients</p>
    </div>
  </section>

  <!-- View All -->
  <div class="view-all-container">
    <a href="collection.html" class="view-all-btn">View All</a>
  </div>

  <!-- Subscribe -->
  <section class="subscribe-section">
    <h2>Stay Connected</h2><br>
    <p>Subscribe to receive exclusive insights on luxury home décor design trends, new and luxe collections/launches, and invitations to private events.</p><br>
    <div class="subscribe-box">
      <input type="email" placeholder="Enter your email address">
      <a href="signup.html">Subscribe</a>
    </div>
  </section>
  <br>

  <!-- Footer -->
  <footer id="footer">
    <div class="footer-container">
      <div class="footer-about">
        <h2>Let's Work Together</h2>
        <h3>Services</h3>
        <p>Residential Design commercial projects design consultation project Management Furniture Curation</p>
      </div>
      <div class="footer-links">
        <h4>Quick Links</h4>
        <ul>
          <li><a href="#">Home</a></li>
          <li><a href="collection.html">Collections</a></li>
          <li><a href="work.html">Work</a></li>
          <li><a href="service.html">Service</a></li>
          <li><a href="aboutus.html">About Us</a></li>
          <li><a href="#">Contact</a></li>
        </ul>
      </div>
      <div class="footer-contact">
        <h4>Contact</h4>
        <ul>
          <li>Email: ram25965@gmail.com</li>
          <li>Phone: +91 8340259655</li>
          <li>Address: NIFT Patna</li>
        </ul>
      </div>
      <div class="footer-social">
        <h4>Follow Us</h4>
        <div class="social-icons">
          <a href="#"><i class="fa-brands fa-facebook"></i></a>
          <a href="#"><i class="fa-brands fa-instagram"></i></a>
          <a href="#"><i class="fa-brands fa-linkedin"></i></a>
          <a href="#"><i class="fa-brands fa-behance"></i></a>
        </div>
      </div>
    </div>
    <div class="footer-bottom">
      <p>© 2025 Signature Collections. All Rights Reserved.<br>Rakesh Kumar</p>
    </div>
  </footer>

  <!-- Slider JS -->
  <script>
    const sliderTrack = document.getElementById("sliderTrack");
    const dots = document.querySelectorAll(".dot");
    let currentIndex = 0;
    const totalSlides = sliderTrack.children.length;

    function moveToSlide(index) {
      sliderTrack.style.transform = `translateX(-${index * 100}%)`;
      dots.forEach(dot => dot.classList.remove("active"));
      dots[index].classList.add("active");
      currentIndex = index;
    }

    dots.forEach((dot, index) => {
      dot.addEventListener("click", () => moveToSlide(index));
    });

    setInterval(() => {
      currentIndex = (currentIndex + 1) % totalSlides;
      moveToSlide(currentIndex);
    }, 4000);
  </script>

</body>
</html>