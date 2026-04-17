  <%@ Page Language="C#" AutoEventWireup="true" %>

<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Plant Disease Analyzer | Home</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --bg-black: #000000;
            --neon-green: #00ff00;
            --dark-gray: #0d0d0d;
            --light-gray: #1a1a1a;
        }

        html { scroll-behavior: smooth; }

        body {
            background-color: var(--bg-black);
            color: white;
            line-height: 1.6;
            overflow-x: hidden;
            scrollbar-width: none;
        }

        body::-webkit-scrollbar { display: none; }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Roboto, sans-serif;
        }

        /* Navigation Bar */
        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 8%;
            background: rgba(0, 0, 0, 0.95);
            position: sticky;
            top: 0;
            z-index: 1000;
            border-bottom: 1px solid var(--light-gray);
            backdrop-filter: blur(10px);
        }

        .logo {
            font-size: 1.4rem;
            font-weight: bold;
            color: var(--neon-green);
            letter-spacing: 2px;
            text-transform: uppercase;
        }

        .nav-links {
            list-style: none;
            display: flex;
            gap: 25px;
        }

        .nav-links a {
            text-decoration: none;
            color: #fff;
            font-size: 14px;
            font-weight: 500;
            padding: 8px 0;
            transition: 0.3s;
            position: relative;
        }

        .nav-links a:hover { color: var(--neon-green); }

        .nav-links a::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            bottom: 0;
            left: 50%;
            background: var(--neon-green);
            transition: all 0.3s ease-in-out;
            transform: translateX(-50%);
            box-shadow: 0 0 10px var(--neon-green);
        }

        .nav-links a:hover::after { width: 100%; }

        /* Hero Section */
        .hero {
            height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            background: radial-gradient(circle at center, #0a240a 0%, #000 85%);
            padding: 0 5%;
        }
/* Hero Section with Background Image */
.hero {
    height: 100vh;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    text-align: center;
    /* படத்தின் மேல் ஒரு கருப்பு நிழல் (Overlay) கொடுத்தால் தான் எழுத்துக்கள் தெளிவாகத் தெரியும் */
    background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)), 
                url('farm.png'); 
    background-size: cover;
    background-position: center;
    background-attachment: fixed; /* Scrolling போது ஒரு இதமான எஃபெக்ட் தரும் */
    padding: 0 5%;
}
        .hero h1 {
            font-size: 3.5rem;
            letter-spacing: 5px;
            margin-bottom: 15px;
        }

        .tagline {
            color: var(--neon-green);
            letter-spacing: 6px;
            font-size: 1.2rem;
            font-weight: 300;
            text-transform: uppercase;
            margin-bottom: 30px;
        }

        .hero-fact {
            color: #888;
            font-size: 0.9rem;
            max-width: 600px;
            font-style: italic;
            line-height: 1.6;
            margin-bottom: 40px;
        }

        /* Dual Buttons Styling */
        .hero-btns {
            display: flex;
            gap: 20px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn-analyze {
            padding: 18px 40px;
            background: transparent;
            color: var(--neon-green);
            text-decoration: none;
            font-weight: bold;
            font-size: 1rem;
            border-radius: 5px;
            border: 2px solid var(--neon-green);
            cursor: pointer;
            transition: 0.5s;
            box-shadow: 0 0 15px rgba(0, 255, 0, 0.1);
            display: flex;
            align-items: center;
            justify-content: center;
            min-width: 220px;
        }

        .btn-analyze i {
            margin-right: 12px;
            font-size: 1.2rem;
        }

        .btn-analyze:hover {
            background: var(--neon-green);
            color: black;
            box-shadow: 0 0 40px var(--neon-green);
            transform: translateY(-3px);
        }

        /* Sections Styling */
        section { padding: 120px 8%; }

        .section-title {
            margin-bottom: 70px;
            font-size: 2.5rem;
            text-align: center;
            letter-spacing: 2px;
        }

        .section-title::after {
            content: '';
            display: block;
            width: 50px;
            height: 3px;
            background: var(--neon-green);
            margin: 20px auto;
        }

        .grid-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
        }

        .work-box {
            background: var(--dark-gray);
            padding: 40px;
            border-radius: 15px;
            border: 1px solid #1a1a1a;
            text-align: center;
            transition: 0.4s;
        }

        .work-box i { font-size: 3rem; color: var(--neon-green); margin-bottom: 20px; }

        .work-box:hover {
            border-color: var(--neon-green);
            transform: translateY(-10px);
            box-shadow: 0 10px 30px rgba(0, 255, 0, 0.05);
        }

        footer {
            padding: 60px 8% 30px;
            background: #000;
            border-top: 1px solid var(--light-gray);
        }

        .footer-content {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 40px;
            margin-bottom: 40px;
        }

        .footer-section h3 {
            color: var(--neon-green);
            font-size: 1.2rem;
            margin-bottom: 20px;
            letter-spacing: 1px;
        }

        .footer-section p, .footer-section a {
            color: #aaa;
            text-decoration: none;
            font-size: 0.9rem;
            margin-bottom: 10px;
            display: block;
        }

        .social-icons { display: flex; gap: 15px; margin-top: 15px; }

        .social-icons a {
            font-size: 1.2rem;
            width: 40px;
            height: 40px;
            border: 1px solid var(--light-gray);
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            color: #fff;
            transition: 0.3s;
        }

        .social-icons a:hover { color: var(--neon-green); border-color: var(--neon-green); }

        .footer-bottom {
            text-align: center;
            padding-top: 30px;
            border-top: 1px solid var(--light-gray);
            color: #666;
            font-size: 14px;
        }

        @media (max-width: 768px) {
            .hero h1 { font-size: 2.2rem; }
            .nav-links { display: none; }
            .hero-btns { flex-direction: column; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav>
            <div class="logo">PLANT ANALYZER</div>
            <ul class="nav-links">
                <li><a href="Home.aspx">HOME</a></li>
                <li><a href="adlogin.aspx">ADMIN</a></li>
                <li><a href="about.aspx">ABOUT</a></li>
               
              <li><a href="Logreg.aspx">SIGNUP</a></li>
                <li><a href="feed.aspx">FEEDBACK</a></li>
            </ul>
        </nav>

        <section class="hero">
            <h1>PLANT DISEASE ANALYZER</h1>
            <p class="tagline">HEALTHY CROPS, BETTER YIELD</p>

            <p class="hero-fact">
                <i class="fa-solid fa-quote-left" style="margin-right: 10px; color: var(--neon-green);"></i>
                Early detection of plant diseases can increase crop yield by up to 40%. Our AI helps you identify issues before they spread to your entire farm.
            </p>

            <div class="hero-btns">
                <button type="button" class="btn-analyze" onclick="location.href='vegies.aspx'">
                    <i class="fa-solid fa-microscope"></i>ANALYZE NOW
                </button>
                <button type="button" class="btn-analyze" onclick="location.href='paymed.aspx'">
                    <i class="fa-solid fa-cart-shopping"></i>BUY MEDICINE
                </button>
            </div>
        </section>

        <section id="how-it-works">
            <h2 class="section-title">HOW IT WORKS</h2>
            <div class="grid-container">
                <div class="work-box">
                    <i class="fa-solid fa-camera-retro"></i>
                    <h3>01. Scan Leaf</h3>
                    <p>Upload a clear image of the affected plant leaf through our secure portal.</p>
                </div>
                <div class="work-box">
                    <i class="fa-solid fa-microscope"></i>
                    <h3>02. AI Analysis</h3>
                    <p>Our intelligent system scans the image for disease patterns and pathogens.</p>
                </div>
                <div class="work-box">
                    <i class="fa-solid fa-file-medical-alt"></i>
                    <h3>03. Diagnosis</h3>
                    <p>Receive an accurate report identifying the specific disease or deficiency.</p>
                </div>
                <div class="work-box">
                    <i class="fa-solid fa-seedling"></i>
                    <h3>04. Get Cure</h3>
                    <p>Get expert suggestions and treatment methods to restore your plant's health.</p>
                </div>
            </div>
        </section>

        <section id="features-target" style="background: #050505;">
            <h2 class="section-title">KEY FEATURES</h2>
            <div class="grid-container">
                <div class="work-box">
                    <i class="fa-solid fa-bolt"></i>
                    <h3>Real-time Detection</h3>
                    <p>Get instant results within seconds of uploading the plant image.</p>
                </div>
                <div class="work-box">
                    <i class="fa-solid fa-database"></i>
                    <h3>Large Dataset</h3>
                    <p>Recognizes over 50+ different types of crop diseases accurately.</p>
                </div>
                <div class="work-box">
                    <i class="fa-solid fa-mobile-screen"></i>
                    <h3>User Friendly</h3>
                    <p>Simple interface designed for farmers and students alike.</p>
                </div>
            </div>
        </section>

        <footer>
            <div class="footer-content">
                <div class="footer-section">
                    <h3>CONTACT US</h3>
                    <p><i class="fa-solid fa-envelope" style="color: var(--neon-green); margin-right: 10px;"></i> support@plantanalyzer.com</p>
                    <p><i class="fa-solid fa-phone" style="color: var(--neon-green); margin-right: 10px;"></i> +91 98765 43210</p>
                    <p><i class="fa-solid fa-location-dot" style="color: var(--neon-green); margin-right: 10px;"></i> Tamil Nadu, India</p>
                </div>
                <div class="footer-section">
                    <h3>QUICK LINKS</h3>
                    <a href="About.aspx">About Project</a>
                    <a href="vegies.aspx">Analyze Leaf</a>
                    <a href="paymed.aspx">Buy Medicine</a>
                    <a href="#how-it-works">Process</a>
                </div>
                <div class="footer-section">
                    <h3>FOLLOW US</h3>
                    <div class="social-icons">
                        <a href="#"><i class="fa-brands fa-facebook-f"></i></a>
                        <a href="#"><i class="fa-brands fa-instagram"></i></a>
                        <a href="#"><i class="fa-brands fa-linkedin-in"></i></a>
                    </div>
                </div>
            </div>
            <div class="footer-bottom">
                <p>© 2026 PLANT DISEASE ANALYZER PROJECT | ALL RIGHTS RESERVED</p>
            </div>
        </footer>
    </form>

    <script src="https://unpkg.com/scrollreveal"></script>
    <script>
        const sr = ScrollReveal({
            origin: 'bottom', distance: '40px', duration: 1000, delay: 200, reset: false
        });
        sr.reveal('.hero h1, .tagline, .hero-fact', { interval: 200 });
        sr.reveal('.btn-analyze', { delay: 600, interval: 200 });
        sr.reveal('.work-box', { interval: 150 });
    </script>
</body>
</html>