 <!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Select Crop | Plant Disease Analyzer</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --neon-green: #00ff00;
            --bg-black: #000000;
            --card-bg: #0a0a0a;
            --border: #1a1a1a;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', system-ui, sans-serif;
        }

        body {
            background-color: var(--bg-black);
            color: white;
            padding: 60px 8%;
            min-height: 100vh;
            text-align: center;
        }

        .header-area { margin-bottom: 50px; }
        .header-area h1 {
            font-size: 2.2rem;
            letter-spacing: 3px;
            font-weight: 900;
            text-shadow: 0 0 10px rgba(0, 255, 0, 0.2);
        }

        .veg-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 25px;
        }

        .veg-card {
            background: var(--card-bg);
            border: 1px solid var(--border);
            border-radius: 20px;
            text-decoration: none;
            color: white;
            transition: 0.4s ease;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: flex-start;
            cursor: pointer;
            overflow: hidden; /* Image card corner-la cut aaga ithu mukkiyam */
            animation: glow-pulse 3s infinite alternate;
        }

        @keyframes glow-pulse {
            0% { border-color: #1a1a1a; box-shadow: 0 0 5px transparent; }
            100% { border-color: var(--neon-green); box-shadow: 0 0 15px rgba(0, 255, 0, 0.1); }
        }

        .veg-card:hover {
            transform: translateY(-10px);
            background: #111;
            border-color: var(--neon-green);
            box-shadow: 0 0 35px rgba(0, 255, 0, 0.4);
        }

        /* Image-ah card kulla full-ah fill panna intha style */
        .crop-img {
            width: 100%;
            height: 180px; /* Card height-ku thaguntha maari adjust pannikoonga */
            object-fit: cover; /* Image distortion aagama full-ah fill aagum */
            transition: 0.5s ease;
        }

        .veg-card:hover .crop-img {
            transform: scale(1.1); /* Hover pannum pothu zoom aagum */
        }

        .veg-card h3 {
            font-size: 1rem;
            font-weight: 700;
            letter-spacing: 1px;
            color: #fff;
            text-transform: uppercase;
            padding: 15px 0; /* Text-ku mattum padding */
            width: 100%;
            background: var(--card-bg);
        }

        .back-btn {
            display: inline-block;
            margin-top: 50px;
            color: #444;
            text-decoration: none;
            font-size: 0.8rem;
            transition: 0.3s;
        }

        .back-btn:hover { color: var(--neon-green); }
    </style>
</head>
<body>

    <div class="header-area">
        <h1>SELECT SPECIMEN</h1>
        <p style="color: #444; margin-top: 10px;">CHOOSE A CROP FOR ANALYSIS</p>
    </div>

    <div class="veg-grid">
        <a href="tomato.aspx?crop=Tomato" class="veg-card">
            <img src="to.avif" alt="Tomato" class="crop-img">
            <h3>Tomato</h3>
        </a>
        <a href="potato.aspx?crop=Potato" class="veg-card">
            <img src="po.avif" alt="Potato" class="crop-img">
            <h3>Potato</h3>
        </a>
        <a href="brinjal.aspx?crop=Brinjal" class="veg-card">
            <img src="brii.jpg" alt="Brinjal" class="crop-img">
            <h3>Brinjal</h3>
        </a>
        <a href="chilli.aspx?crop=Chilli" class="veg-card">
            <img src="chi.avif" alt="Chilli" class="crop-img">
            <h3>Chilli</h3>
        </a>
        <a href="onion.aspx?crop=Onion" class="veg-card">
            <img src="on.avif" alt="Onion" class="crop-img">
            <h3>Onion</h3>
        </a>
        <a href="cabbage.aspx?crop=Cabbage" class="veg-card">
            <img src="cab.avif" alt="Cabbage" class="crop-img">
            <h3>Cabbage</h3>
        </a>
        <a href="carrot.aspx?crop=Carrot" class="veg-card">
            <img src="car.avif" alt="Carrot" class="crop-img">
            <h3>Carrot</h3>
        </a>
        <a href="cucumber.aspx?crop=Cucumber" class="veg-card">
            <img src="cu.avif" alt="Cucumber" class="crop-img">
            <h3>Cucumber</h3>
        </a>
        <a href="okra.aspx?crop=Okra" class="veg-card">
            <img src="ok.avif" alt="Okra" class="crop-img">
            <h3>Okra</h3>
        </a>
        <a href="beans.aspx?crop=Beans" class="veg-card">
            <img src="be.avif" alt="Beans" class="crop-img">
            <h3>Beans</h3>
        </a>
        <a href="cauliflower.aspx?crop=Cauliflower" class="veg-card">
            <img src="cau.avif" alt="Cauliflower" class="crop-img">
            <h3>Cauliflower</h3>
        </a>
        <a href="raa.aspx?crop=Radish" class="veg-card">
            <img src="ra.avif" alt="Radish" class="crop-img">
            <h3>Radish</h3>
        </a>
    </div>

    <a href="Home.aspx" class="back-btn">RETURN TO HOME</a>

    <script>
        document.querySelectorAll('.veg-card').forEach(card => {
            card.addEventListener('click', function(e) {
                const targetUrl = this.getAttribute('href');
                window.location.href = targetUrl;
            });
        });
    </script>

</body>
</html>