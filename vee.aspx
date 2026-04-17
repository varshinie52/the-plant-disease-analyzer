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
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 25px;
        }

        .veg-card {
            background: var(--card-bg);
            border: 1px solid var(--border);
            padding: 40px 15px;
            border-radius: 20px;
            text-decoration: none;
            color: white;
            transition: 0.4s ease;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            cursor: pointer; /* Kai symbol varathukku */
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

        .emoji-box {
            font-size: 3.5rem;
            margin-bottom: 15px;
            display: block;
            transition: 0.3s;
        }

        .veg-card:hover .emoji-box {
            transform: scale(1.2);
            filter: drop-shadow(0 0 15px var(--neon-green));
        }

        .veg-card h3 {
            font-size: 1rem;
            font-weight: 700;
            letter-spacing: 1px;
            color: #fff;
            text-transform: uppercase;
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
            <span class="emoji-box">🍅</span>
            <h3>Tomato</h3>
        </a>
        <a href="potato.aspx?crop=Potato" class="veg-card">
            <span class="emoji-box">🥔</span>
            <h3>Potato</h3>
        </a>
        <a href="brinjal.aspx?crop=Brinjal" class="veg-card">
            <span class="emoji-box">🍆</span>
            <h3>Brinjal</h3>
        </a>
        <a href="chilli.aspx?crop=Chilli" class="veg-card">
            <span class="emoji-box">🌶️</span>
            <h3>Chilli</h3>
        </a>
        <a href="onion.aspx?crop=Onion" class="veg-card">
            <span class="emoji-box">🧅</span>
            <h3>Onion</h3>
        </a>
        <a href="cabbage.aspx?crop=Cabbage" class="veg-card">
            <span class="emoji-box">🥬</span>
            <h3>Cabbage</h3>
        </a>
        <a href="carrot.aspx?crop=Carrot" class="veg-card">
            <span class="emoji-box">🥕</span>
            <h3>Carrot</h3>
        </a>
        <a href="cucumber.aspx?crop=Cucumber" class="veg-card">
            <span class="emoji-box">🥒</span>
            <h3>Cucumber</h3>
        </a>
        <a href="okra.aspx?crop=Okra" class="veg-card">
            <span class="emoji-box">🌶</span>
            <h3>Okra</h3>
        </a>
   <a href="beans.aspx?crop=Beans" class="veg-card">
    <span class="emoji-box">🫛</span> 
    <h3>Beans</h3>
</a>
        </a>
        <a href="cauliflower.aspx?crop=Cauliflower" class="veg-card">
            <span class="emoji-box">🥦</span>
            <h3>Cauliflower</h3>
        </a>
        <a href="radish.aspx?crop=Radish" class="veg-card">
            <span class="emoji-box">🌱</span>
            <h3>radish</h3>
        </a>
    </div>

    <a href="Home.aspx" class="back-btn">RETURN TO HOME</a>

    <script>
        // Intha script neenga card-ah click pannum pothu correct-ana page-ku kootitu pogum
        document.querySelectorAll('.veg-card').forEach(card => {
            card.addEventListener('click', function(e) {
                // Link default-ah work aagala-na ithu help pannum
                const targetUrl = this.getAttribute('href');
                window.location.href = targetUrl;
            });
        });
    </script>

</body>
</html>
                    