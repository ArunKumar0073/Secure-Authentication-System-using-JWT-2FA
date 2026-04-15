

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Design Collections</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
    /* Global Styles */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    /* background: #f5f5f5; */
}
html {
  scroll-behavior: smooth;
}


.navbar {
  display: flex;
  justify-content: space-between;
  align-items: center; /* vertical centering */
  /* background: #fff; */
  padding: 12px 24px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.06);
  position: relative;
  z-index: 1000;

}

/* links inside the navbar (desktop) */
.nav-links {
  display: flex;
  /* flex-direction: row; ensures horizontal layout */
  gap: 22px;
  align-items: center;
position: absolute;
top: 20px;
left: 725px;
z-index: 1000;
}

.nav-links a {
 position: relative; /* This anchors the ::after element */
  text-decoration: none;
  color: #000;
  font-weight: 600;
  letter-spacing: 0.4px;
  padding: 6px 4px;
  display: inline-block;


}

.nav-links a:hover {
    color: #4285f4;
}

.nav-links a::after {
    content: '';
    position: absolute;
    bottom: 0;
    left: 0;
    width: 0;
    height: 2px;
    background-color: #4285f4;
    transition: width 0.3s ease;
}

.nav-links a:hover::after {
    width: 100%;
}

.menu-toggle {
  display: none;
  font-size: 1.5rem;
  cursor: pointer;
  position: absolute;
  top: 20px;
  right: 20px;
  z-index: 1001;
}
.mobile-menu a {
  text-decoration: none;
  color: #333;
  font-weight: 600;
  font-size: 16px;
  padding: 10px 14px;
  border-radius: 6px;
  transition: background-color 0.3s ease, color 0.3s ease;
}
.mobile-menu a:hover {
border-bottom: 2px solid #4285f4; /* blue underline on hover */
  color: #4285f4;
}


.mobile-menu {
  display: none;
  flex-direction: column;
  gap: 15px;
  background-color: #fff;
  padding: 10px;
  position: absolute;
  top: 70px;
  right: 20px;
  box-shadow: 0 4px 8px rgba(0,0,0,0.1);
  z-index: 1000;
}

.mobile-menu.active {
  display: flex;
}

@media (max-width: 768px) {
  .menu-toggle {
    display: block;
  }

  .nav-links {
    display: none;
  }
}


/* Collection Section */
.collection-container {
    max-width: 1200px;
    margin: 50px auto;
    background: #fff;
    border-radius: 12px;
    padding: 20px;
    position: relative;
}

.header-text {
    font-size: 28px;
    font-weight: bold;
    text-align: left;
    margin-left:100px;
    position: absolute;
    top: 80px;
}

.desc {
    font-size: 14px;
    max-width: 450px;
    line-height: 1.4;
    position: absolute;
    right: 50px;
    top: 50px;
}

.btn-connect {
    padding: 8px 18px;
    background: black;
    color: white;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    position: absolute;
    right: 385px;
    top: 150px;
    text-decoration: none;
}

/* Cards */
.cards {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 25px;
    margin-top: 220px;
}

.card {
    background: #f0f0f0;
    border-radius: 10px;
    overflow: hidden;
    text-align: center;
}

.card img {
    width: 100%;
    height: 300px;
    object-fit: cover;
}

.card-body {
    padding: 10px;
}

.card-title {
    font-size: 16px;
    font-weight: bold;
}

.card-sub {
    font-size: 12px;
    margin-top: 2px;
    color: #555;
}

.quick-view a {
    display: inline-block;
    padding: 6px 14px;
    background: black;
    color: white;
    border: 1px solid #ccc;
    border-radius: 8px;
    font-size: 15px;
    text-decoration: none;
    margin-top: 10px;
}

/* Screen Space Section */
.screen-space {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
    margin: 40px auto;
    max-width: 1200px;
}

.left-box, .right-box {
    flex: 1 1 300px;
    padding: 30px;
    border-radius: 12px;
}

.left-box {
    background: #000;
    color: #fff;
    text-align: center;
}

.left-box h3 {
    margin: 0;
    font-size: 20px;
    font-weight: bold;
}

.right-box {
    background: #fff;
    border: 1px solid #ddd;
    position: relative;
    text-align: center;
}

.right-box p {
    margin: 0;
    font-size: 14px;
    line-height: 1.4;
}

.right-box button {
    margin-top: 15px;
    padding: 8px 16px;
    background: black;
    color: white;
    border: none;
    border-radius: 8px;
    cursor: pointer;
}

/* Header Section */
.header-section {
    text-align: center;
    padding: 40px 20px;
    position: relative;
}

.header-section h2 {
    font-size: 24px;
    margin-bottom: 10px;
}

h4.pre {
    padding: 8px 10px;
    background: #B4ADAD;
    color: black;
    border-radius: 6px;
    display: inline-block;
    font-weight: normal;
    margin-bottom: 10px;
}

.header-section p {
    max-width: 450px;
    margin: 0 auto;
    font-size: 14px;
    color: #555;
}

/* Featured Collection */
.featured-collection {
    display: flex;
    justify-content: center;
    padding: 20px;
}

.featured-box {
    position: relative;
    width: 100%;
    max-width: 900px;
    border-radius: 8px;
    overflow: hidden;
}

.featured-img {
    width: 100%;
    height: 500px;
    object-fit: cover;
}

.featured-text {
    position: absolute;
    top: 250px;
    left: 40px;
    color: white;
}

.featured-text h4 {
    font-size: 14px;
    margin-bottom: 5px;
}

.featured-text h2 {
    font-size: 28px;
    margin-bottom: 5px;
}

.featured-text p {
    font-size: 14px;
}

.explore-btn {
    position: absolute;
    top: 20px;
    right: 20px;
    padding: 6px 14px;
    border: none;
    border-radius: 6px;
    background: rgba(255,255,255,0.8);
    cursor: pointer;
}

/* Additional Cards Section */
.cards-section {
  display: grid;
  grid-template-columns: repeat(3, 1fr); /* 3 cards in a row on desktop */
  gap: 20px;
  max-width: 1200px;
  margin: 40px auto; /* center the grid */
  padding: 10px;
}

.cards-section .card {
  background: #f0f0f0;
  border-radius: 10px;
  overflow: hidden;
  text-align: center;
}

.cards-section .card img {
  width: 100%;
  height: 250px;
  object-fit: cover;
  border-radius: 8px 8px 0 0;
}

.cards-section .card h3 {
  font-size: 16px;
  margin: 10px 0;
  
}

/* Responsive */
@media(max-width: 1024px) {
  .cards-section {
    grid-template-columns: repeat(2, 1fr); /* 2 cards per row */
  }
}
.card a{
    text-decoration: none;
    color: black;
}

@media(max-width: 768px) {
  .cards-section {
    grid-template-columns: 1fr; /* 1 card per row on mobile */
    margin-left: 40px;
  }
}

.cards-section .card p {
    font-size: 12px;
    color: #555;
}

/* Footer */
footer {
    background: #f1f1f1;
    padding: 40px 28px;
    border-top: 1px solid rgba(0,0,0,0.05);
}

.footer-container {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px,1fr));
    gap: 30px;
}

.footer-about p {
    line-height: 1.5;
}

.footer-links h4, .footer-contact h4, .footer-social h4 {
    margin-bottom: 12px;
    color: #222;
    font-size: 16px;
}

.footer-links ul, .footer-contact ul {
    list-style: none;
    padding: 0;
    margin: 0;
}

.footer-links ul li, .footer-contact ul li {
    margin-bottom: 8px;
}

.footer-links a {
    text-decoration: none;
    color: #555;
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
    font-size: 14px;
    color: #555;
}

/* Popup */
.popup-overlay {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.6);
    display: none;
    justify-content: center;
    align-items: center;
    z-index: 1000;
    overflow-y: auto;
    padding: 20px;
}

.popup-box {
    background: #fff;
    border-radius: 10px;
    width: 80%;
    max-width: 900px;
    display: flex;
    flex-wrap: wrap;
    padding: 20px;
    gap: 20px;
}

.popup-box img {
    width: 100%;
    max-width: 400px;
    border-radius: 8px;
    object-fit: cover;
}

.popup-content {
    flex: 1;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
}

.popup-content h2 {
    margin: 0;
    font-size: 24px;
}

.popup-content p.description {
    margin: 10px 0;
    line-height: 1.5;
}

.popup-content .price {
    font-size: 20px;
    font-weight: bold;
    margin: 10px 0;
}

.quantity {
    display: flex;
    align-items: center;
    margin-bottom: 20px;
}

.quantity button {
    width: 30px;
    height: 30px;
    background: #eee;
    border: none;
    font-size: 18px;
    cursor: pointer;
}

.quantity input {
    width: 50px;
    text-align: center;
    margin: 0 10px;
    font-size: 16px;
    border: 1px solid #ccc;
    border-radius: 4px;
    height: 30px;
}

.buy-btn {
    background: #000;
    color: #fff;
    padding: 12px;
    border: none;
    font-size: 16px;
    cursor: pointer;
    border-radius: 6px;
}

.buy-btn:hover {
    background: #333;
}

.close-btn {
    position: absolute;
    top: 10px;
    right: 15px;
    font-size: 28px;
    cursor: pointer;
    color: #333;
}

/* Responsive */
@media(max-width:1024px) {
    .desc {
        position: static;
        text-align: center;
        margin-bottom: 10px;
    }
    .btn-connect {
        position: static;
        display: block;
        margin: 10px auto;
    }
    .cards {
        grid-template-columns: repeat(2, 1fr);
    }
}

@media(max-width:768px) {
    .nav-links { display: none; }
    .menu-toggle { display: block; color: black; }
    .nav-links.mobile { display: flex; 
        
    }
    .screen-space { flex-direction: row;  height: 400px;}
    .featured-text { position: absolute; top: 1px; left: 5px; padding: 10px; border-radius: 8px;  }
    .explore-btn { position: absolute; left: 360px;width: 100px; }
    .cards { grid-template-columns: 1fr; margin-top: 100px; }
    .popup-box { flex-direction: column; align-items: center; }
    .popup-content { margin-left: 0; text-align: center; }
}
/* ---------- Responsive Styles ---------- */
@media (max-width: 1024px) {
  .collection-container {
    width: 90%;
    padding: 35px 20px;
  }
  .header-text {
    font-size: 28px;
    position: absolute;
    top: 40px;
    left: 10px;
    
  }
  .desc {
    font-size: 15px;
    max-width: 600px;
    margin-top: 80px;
  }
}

@media (max-width: 768px) {
  .collection-container {
    width: 95%;
    padding: 30px 15px;
  }
  .header-text {
    font-size: 24px;
  }
  .desc {
    font-size: 14px;
    max-width: 100%;
  }
  .btn-connect {
    width: 100%;
    padding: 12px 0;
    text-decoration: none;
  }
}
.cards-section {
    flex-direction: column;
    align-items: center;
    
  }

  .cards-section .card {
    width: 90%;
    max-width: 300px;
  }
 


@media (max-width: 480px) {
  .collection-container {
    padding: 25px 10px;
  }
  .header-text {
    font-size: 20px;
  }
  .desc {
    font-size: 13px;
  }
}
@media (max-width: 768px) {
  .cards-section {
    flex-direction: column;
    align-items: center;
  }

  .cards-section .card {
    width: 90%;
  }
}

</style>
</head>
<body>
  
<!-- Navbar -->
<div class="navbar">
  <!-- <div class="logo"><img src="imges/attand_logo.png" alt="Logo"> -->
    <h2 style="
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    font-weight: 700;
    font-size: 32px;
    color: #222;
    text-transform: capitalize;
    letter-spacing: 1px;
    display: inline-block;
    padding-bottom: 6px;
    margin-bottom: 0;            /* changed so not create extra space */
    font-style: oblique;
  ">Indris</h2>
  </div>
  <div class="menu-toggle" id="menuToggle"><i class="fas fa-ellipsis-v"></i></div>
  <div class="nav-links" id="navLinks">
    <a href="./dashboard.jsp">Home</a>
    <a href="./collection.jsp">Collection</a>
    <a href="./work.html">Work</a>
    <a href="./service.html">Service</a>
    <a href="./aboutus.html">About Us</a>
    <a href="#footer">Contact Us</a>
  </div>
</div>
<div class="mobile-menu" id="mobileMenu">
  <a href="dashboard.jsp">HOME</a>
  <a href="collection.jsp">COLLECTIONS</a>
  <a href="work.html">WORK</a>
  <a href="service.html">SERVICES</a>
  <a href="aboutus.html">ABOUT</a>
  <a href="#">CONTACT</a>
</div>


<!-- Main Collection -->
<div class="collection-container">
  <div class="header-text">Design Collections</div>
  <p class="desc">
    From vision to realization, every design here tells a story of innovation and function. Explore the collection to see how imagination can meet your needs.
  </p>
  <a href="https://www.linkedin.com/in/rakesh-kumar-mandal-45a465316?utm_source=share&utm_campaign=share_via&utm_content=profile&utm_medium=ios_app"><button class="btn-connect" style="color: white; text-decoration: none;">Let's Connect</button></a>

  <div class="cards">
    <!-- Card 1 -->
    <div class="card">
      <img src="images/3.png" alt="Nivara">
      <div class="card-body">
        <div class="card-title">NIVARA</div>
        <div class="card-sub">Modern Living Spaces</div>
        <div class="quick-view">
          <a href="#" class="quick-btn" data-title="NIVARA" data-sub="Modern Living Spaces" data-img="images/3.png" data-price="₹12,000" data-description="A sculptural center table blending grace and comfort." style="color: white;">Quick View</a>
        </div>
      </div>
    </div>
    <!-- Card 2 -->
    <div class="card">
      <img src="images/1.jpg" alt="Qubo">
      <div class="card-body">
        <div class="card-title">Qubo</div>
        <div class="card-sub">Study Light</div>
        <div class="quick-view">
          <a href="#" class="quick-btn" data-title="Qubo" data-sub="Study Light" data-img="images/1.jpg" data-price="₹2,500" data-description="GeoForm Series inspired by geometric structures." style="color: white;">Quick View</a>
        </div>
      </div>
    </div>
    <!-- Card 3 -->
    <div class="card">
      <img src="images/5.png" alt="Neuro-Bit">
      <div class="card-body">
        <div class="card-title">Neuro-Bit</div>
        <div class="card-sub">Independent Eating</div>
        <div class="quick-view">
          <a href="#" class="quick-btn" data-title="Neuro-Bit" data-sub="Independent Eating" data-img="images/5.png" data-price="₹15,000" data-description="Ergonomic design for paralysis patients." style="color: white;">Quick View</a>
        </div>
      </div>
    </div>
    <!-- Card 4 -->
    <div class="card">
      <img src="images/aurobar.png" alt="OUROBAR">
      <div class="card-body">
        <div class="card-title">OUROBAR</div>
        <div class="card-sub">Cycle of Rebirth</div>
        <div class="quick-view">
          <a href="#" class="quick-btn" data-title="OUROBAR" data-sub="Cycle of Rebirth" data-img="images/aurobar.png" data-price="₹18,000" data-description="Modern bar stool inspired by Ouroboros." style="color: white;">Quick View</a>
        </div>
      </div>
    </div>
    <!-- Card 5 -->
    <div class="card">
      <img src="images/helixa.png" alt="Helixa">
      <div class="card-body">
        <div class="card-title">Helixa</div>
        <div class="card-sub">Smart Helmet</div>
        <div class="quick-view">
          <a href="#" class="quick-btn" data-title="Helixa" data-sub="Smart Helmet" data-img="images/helixa.png" data-price="₹20,000" data-description="Next-gen helmet with comfort and safety." style="color: white;">Quick View</a>
        </div>
      </div>
    </div>
    <!-- Card 6 -->
    <div class="card">
      <img src="images/Eleumina.png" alt="Eleumina">
      <div class="card-body">
        <div class="card-title">Eleumina</div>
        <div class="card-sub">Tradition & Light</div>
        <div class="quick-view">
          <a href="#" class="quick-btn" data-title="Eleumina" data-sub="Tradition & Light" data-img="images/Eleumina.png" data-price="₹8,500" data-description="Wall lighting inspired by traditional motifs." style="color: white;"> Quick View</a>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- Screen Space Section -->
<div class="screen-space">
  <div class="left-box">
    <h3>From Screens to Spaces, I Design It All.</h3>
  </div>
  <div class="right-box">
    <p>Explore how thoughtful design—digital or physical—can elevate your brand and user experience..</p>
    <a href="https://www.linkedin.com/in/rakesh-kumar-mandal-45a465316?utm_source=share&utm_campaign=share_via&utm_content=profile&utm_medium=ios_app"><button>content us</button></a>
  </div>
</div>

<!-- Header Section -->
<div class="header-section">
  <h4 class="pre">Reimagining Digital Experiences</h4>
  <h2>Ui/Ux Design Case study</h2>
  <p>Case studies that go beyond the interface—analyzing real apps and 
rethinking their design for better usability, clarity, and engagement</p>
</div>

<!-- Featured Collection -->
<div class="featured-collection">
  <div class="featured-box">
    <img src="images/KFC uiux.jpg" alt="Featured" class="featured-img">
    <div class="featured-text">
      <h4>Featured Collection</h4>
      <a href="https://www.behance.net/gallery/223415835/A-Smart-Restaurant-Menu-UIUX" style="text-decoration: none; color: white;"><h2>Executive CaseStudy</h2></a>
      
    </div>
   <a href="https://www.behance.net/gallery/223415835/A-Smart-Restaurant-Menu-UIUX"><button class="explore-btn">Explore</button></a>
  </div>
</div>

<!-- Additional Cards Section -->
<div class="cards-section">
  <div class="card">
    <img src="images/mobile sin.jpg" alt="Card 1">
    <a href="https://www.behance.net/gallery/221119417/Designing-an-Efficient-Mobile-App-Signup-Flow"><h3>Mobile App Signup Flow</h3></a>
  </div>
  <div class="card">
    <img src="images/email template.jpg" alt="Card 2">
    <a href="https://www.behance.net/gallery/223446015/Engaging-Email-Marketing-Templates"><h3>Email Template</h3></a>
  </div>
  <div class="card">
    <img src="images/KFC uiux.jpg" alt="Card 3">
   <a href="https://www.behance.net/gallery/223415835/A-Smart-Restaurant-Menu-UIUX"><h3>Restaurant Menu</h3></a>
  </div>
</div>

<!-- Footer -->
<footer id="footer">
  <div class="footer-container">
    <div class="footer-about">
      <h4>Let's Work Together</h4><br>
      <p>Residential Design commercial projects design consultation project Management Furniture Curation</p>
    </div>
    <div class="footer-links">
      <h4>Links</h4>
      <ul>
        <li><a href="dashboard.jspl">Home</a></li>
        <li><a href="collection.jspl">Collections</a></li>
        <li><a href="work.html">Work</a></li>
        <li><a href="service.html">Services</a></li>
        <li><a href="aboutus.html">About us</a></li>

      </ul>
    </div>
    <div class="footer-contact">
      <h4>Contact</h4>
      <ul>
        <li>Email: ram259655@gmail.com</li>
        <li>Phone: 7739247969</li>
        <li>Address: NIFT patna</li>
      </ul>
    </div>
    <div class="footer-social">
      <h4>Follow Us</h4>
      <div class="social-icons">
        <a href="https://www.facebook.com/share/1AKPioa1jm/?mibextid=wwXIfr"><i class="fab fa-facebook"></i></a>
        <a href="https://www.instagram.com/hum_rakesh_?igsh=NG9qdXFxZmhvaGN0&utm_source=qr"><i class="fab fa-instagram"></i></a>
        <a href="https://www.linkedin.com/in/rakesh-kumar-mandal-45a465316?utm_source=share&utm_campaign=share_via&utm_content=profile&utm_medium=ios_app"><i class="fab fa-linkedin"></i></a>
        <a href="https://www.behance.net/rakeshmandal39"><i class="fab fa-behance"></i></a>
      </div>
    </div>
  </div>
  <div class="footer-bottom">© 2025 Design Collections. All rights reserved.<br>Rakesh Kumar</div>
</footer>

<!-- Popup -->
<div class="popup-overlay" id="popup">
  <div class="popup-box" id="popupBox">
    <span class="close-btn" id="closeBtn">&times;</span>
    <img src="" id="popupImg" alt="Popup Image">
    <div class="popup-content">
      <h2 id="popupTitle">Product Title</h2>
      <p class="description" id="popupDesc">Product description goes here.</p>
      <div class="price" id="popupPrice">₹0</div>
      <div class="quantity">
        <button id="minus">-</button>
        <input type="text" id="qty" value="1">
        <button id="plus">+</button>
      </div>
      <button class="buy-btn">Buy Now</button>
    </div>
  </div>
</div>
<script>
  const menuToggle = document.getElementById('menuToggle');
  const mobileMenu = document.getElementById('mobileMenu');

  menuToggle.addEventListener('click', () => {
    mobileMenu.classList.toggle('active');
     document.addEventListener('click', function (event) {
    const isClickInsideMenu = mobileMenu.contains(event.target);
    const isClickOnToggle = menuToggle.contains(event.target);

    if (!isClickInsideMenu && !isClickOnToggle) {
      mobileMenu.classList.remove('active');
    }
  });

  });
</script>
<script>



// Popup
const quickButtons = document.querySelectorAll('.quick-btn');
const popup = document.getElementById('popup');
const popupImg = document.getElementById('popupImg');
const popupTitle = document.getElementById('popupTitle');
const popupDesc = document.getElementById('popupDesc');
const popupPrice = document.getElementById('popupPrice');
const closeBtn = document.getElementById('closeBtn');
const qtyInput = document.getElementById('qty');
const plusBtn = document.getElementById('plus');
const minusBtn = document.getElementById('minus');

quickButtons.forEach(btn => {
  btn.addEventListener('click', e => {
    e.preventDefault();
    popupImg.src = btn.dataset.img;
    popupTitle.textContent = btn.dataset.title;
    popupDesc.textContent = btn.dataset.description;
    popupPrice.textContent = btn.dataset.price;
    qtyInput.value = 1;
    popup.style.display = 'flex';
  });
});

function closePopup() { popup.style.display = 'none'; }
closeBtn.addEventListener('click', closePopup);
popup.addEventListener('click', e => { if(e.target===popup) closePopup(); });
plusBtn.addEventListener('click', ()=>{ qtyInput.value=parseInt(qtyInput.value)+1; });
minusBtn.addEventListener('click', ()=>{ if(qtyInput.value>1) qtyInput.value=parseInt(qtyInput.value)-1; });
</script>

</body>
</html>
