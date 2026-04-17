 <!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us | Plant Disease Analyzer</title>
    <link href="https://fonts.googleapis.com/css2?family=Anton&family=Inter:wght@300;400;700&display=swap" rel="stylesheet">
    <style>
        /* CSS STYLING */
        :root {
            --neon-green: #39FF14;
            --black: #000000;
            --dark-gray: #0a0a0a;
            --white: #ffffff;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background-color: var(--black);
            color: var(--white);
            font-family: 'Inter', sans-serif;
            overflow-x: hidden;
        }

        /* SECTION WRAPPER */
        .section-container {
            position: relative;
            width: 100%;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 80px 5%;
            border-bottom: 1px solid #1a1a1a;
        }

        /* BIG TYPOGRAPHY BACKGROUND */
        .bg-text {
            position: absolute;
            font-family: 'Anton', sans-serif;
            font-size: clamp(100px, 25vw, 350px);
            line-height: 0.8;
            color: transparent;
            -webkit-text-stroke: 1px rgba(57, 255, 20, 0.1);
            text-transform: uppercase;
            z-index: 1;
            white-space: nowrap;
            user-select: none;
            left: 50%;
            top: 50%;
            transform: translate(-50%, -50%);
        }

        .neon-fill {
            color: var(--neon-green);
            -webkit-text-stroke: 0;
            opacity: 0.07;
            text-shadow: 0 0 50px var(--neon-green);
        }

        /* CONTENT OVERLAY */
        .content-box {
            position: relative;
            z-index: 2;
            display: grid;
            grid-template-columns: 1fr 1.2fr;
            gap: 60px;
            align-items: center;
            max-width: 1200px;
            width: 100%;
        }

        .reverse {
            grid-template-columns: 1.2fr 1fr;
        }

        /* TEXT CONTENT */
        .text-area h1.main-title {
            font-size: 3.5rem;
            color: var(--neon-green);
            font-family: 'Anton', sans-serif;
            margin-bottom: 5px;
        }

        .text-area h2 {
            font-size: clamp(2rem, 4vw, 3rem);
            font-weight: 900;
            color: var(--neon-green);
            text-transform: uppercase;
            margin-bottom: 20px;
            line-height: 1;
        }

        .text-area p {
            font-size: 1.1rem;
            line-height: 1.8;
            color: #cccccc;
            margin-bottom: 20px;
            max-width: 550px;
        }

        .highlight-box {
            border-left: 3px solid var(--neon-green);
            padding-left: 20px;
            margin-top: 30px;
            background: rgba(57, 255, 20, 0.03);
            padding-top: 15px;
            padding-bottom: 5px;
        }

        /* IMAGE STYLING */
        .image-frame {
            position: relative;
            width: 100%;
            border: 2px solid var(--neon-green);
            padding: 10px;
            background: var(--black);
            transition: 0.5s ease;
            box-shadow: 0 0 20px rgba(57, 255, 20, 0.2);
        }

        .image-frame:hover {
            box-shadow: 0 0 40px rgba(57, 255, 20, 0.5);
            transform: translateY(-10px);
        }

        .image-frame img {
            width: 100%;
            display: block;
        }

        /* CROP GRID */
        .crop-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(100px, 1fr));
            gap: 15px;
            margin-top: 30px;
        }

        .crop-item {
            border: 1px solid rgba(57, 255, 20, 0.4);
            padding: 10px;
            text-align: center;
            font-size: 0.8rem;
            color: var(--white);
            transition: 0.3s;
        }

        .crop-item span {
            display: block;
            color: var(--neon-green);
            font-weight: bold;
            font-size: 1.2rem;
            margin-bottom: 5px;
        }

        .crop-item:hover {
            background: var(--neon-green);
            color: var(--black);
        }

        .crop-item:hover span {
            color: var(--black);
        }

        /* FOOTER */
        footer {
            text-align: center;
            padding: 60px;
            font-size: 0.9rem;
            color: #777;
            border-top: 1px solid #1a1a1a;
        }

        @media (max-width: 900px) {
            .content-box, .reverse { grid-template-columns: 1fr; text-align: center; }
            .bg-text { font-size: 120px; }
            .image-area { order: -1; }
            .highlight-box { border-left: none; border-top: 3px solid var(--neon-green); }
        }
    </style>
</head>
<body>

    <section class="section-container">
        <div class="bg-text">PLANT <span class="neon-fill">PLANT</span></div>
        <div class="content-box">
            <div class="text-area">
                <h1 class="main-title">PLANT DISEASE ANALYZER</h1>
                <p style="color: var(--neon-green); font-weight: bold; margin-bottom: 30px;">Smart Technology for Healthier Crops</p>
                <h2>WELCOME</h2>
                <p>Agriculture is facing unprecedented challenges from evolving pathogens. At Plant Disease Analyzer, we provide a state-of-the-art digital solution to help farmers and agriculture enthusiasts stay ahead.</p>
                <p>Our platform uses advanced analysis to bridge the gap between traditional farming wisdom and modern diagnostic accuracy.</p>
            </div>
            <div class="image-area">
                <div class="image-frame">
                    <img src="farmer.png" alt="Farmer examining healthy crop">
                </div>
            </div>
        </div>
    </section>

    <section class="section-container">
        <div class="bg-text">ANALYZER <span class="neon-fill">ANALYZER</span></div>
        <div class="content-box reverse">
            <div class="image-area">
                <div class="image-frame">
                    <img src="pl.avif" alt="Healthy tomato field">
                </div>
            </div>
            <div class="text-area">
                <h2>OUR MISSION</h2>
                <p>Our mission is simple: <strong>Protect crops and minimize loss.</strong> We are committed to making plant pathology accessible to everyone.</p>
                <p>By providing instant, accurate disease detection, we enable timely intervention, helping to safeguard livelihoods and improve food security.</p>
            </div>
        </div>
    </section>

    <section class="section-container">
        <div class="bg-text">PLANT <span class="neon-fill">PLANT</span></div>
        <div class="content-box">
            <div class="text-area">
                <h2>SUPPORTED CROPS</h2>
                <p>We analyze <strong>78 different diseases</strong> across these 12 critical staples:</p>
                <div class="crop-grid">
                    <div class="crop-item"><span>R</span>Radish</div>
                    <div class="crop-item"><span>T</span>Tomato</div>
                    <div class="crop-item"><span>P</span>Potato</div>
                    <div class="crop-item"><span>C</span>Cauliflower</div>
                    <div class="crop-item"><span>B</span>Beans</div>
                    <div class="crop-item"><span>O</span>Okra</div>
                    <div class="crop-item"><span>C</span>Carrot</div>
                    <div class="crop-item"><span>C</span>Cabbage</div>
                    <div class="crop-item"><span>C</span>Chilli</div>
                    <div class="crop-item"><span>B</span>Brinjal</div>
                    <div class="crop-item"><span>C</span>Cucumber</div>
                    <div class="crop-item"><span>O</span>Onion</div>
                </div>
            </div>
            <div class="image-area">
                <p style="font-size: 5rem; font-family: 'Anton'; color: var(--neon-green); opacity: 0.3;">78<br>DISEASES</p>
            </div>
        </div>
    </section>

    <section class="section-container">
        <div class="bg-text">CARE <span class="neon-fill">CARE</span></div>
        <div class="content-box reverse">
            <div class="image-area">
                <div class="image-frame">
                    <img src="medi.png" alt="Agricultural medicine bottles">
                </div>
            </div>
            <div class="text-area">
                <h2>INTEGRATED MEDICINE SUPPORT</h2>
                <p>Diagnosis is only the beginning. Our platform includes a dedicated <strong>Agricultural Medicine Support</strong> section.</p>
                <div class="highlight-box">
                    <p>Once a disease is identified, we provide curated recommendations for the most effective remedies. You can view, compare, and purchase trusted treatments directly through our partners.</p>
                </div>
            </div>
        </div>
    </section>

    <footer>
        &copy; 2026 Plant Disease Analyzer | Cultivating a Healthier Future, One Plant at a Time.
    </footer>

</body>
</html>