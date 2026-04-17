 <!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PlanCare | Medicine Products</title>
    <style>
        :root {
            --bg: #0a0a0a;
            --card: #111111;
            --neon: #00ff00;
            --white: #ffffff;
            --border: #222222;
        }

        body {
            background-color: var(--bg);
            color: var(--white);
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 0;
            overflow-x: hidden;
        }

        /* --- Navigation with sleek LINE EFFECT --- */
        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 6%;
            border-bottom: 1px solid #1a1a1a;
            position: sticky;
            top: 0;
            background: rgba(10, 10, 10, 0.98);
            z-index: 1000;
        }

        .logo {
            font-size: 26px;
            font-weight: 800;
            color: var(--neon);
            text-decoration: none;
            text-transform: uppercase;
        }

        .nav-links {
            display: flex;
            gap: 35px;
        }

        .nav-links a {
            color: var(--white);
            text-decoration: none;
            font-size: 15px;
            font-weight: 500;
            transition: 0.3s;
            position: relative;
        }

        .nav-links a::after {
            content: '';
            position: absolute;
            width: 0%;
            height: 2px;
            background: var(--neon);
            bottom: -5px;
            left: 0;
            transition: 0.3s ease;
            box-shadow: 0 0 5px var(--neon);
        }

        .nav-links a:hover::after { width: 100%; }
        .nav-links a:hover { color: var(--neon); }

        .cart-btn {
            border: 1px solid #333;
            padding: 10px 20px;
            border-radius: 8px;
            text-decoration: none;
            color: var(--white);
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        /* --- UPDATED HERO SECTION WITH IMAGE --- */
        .hero-banner {
            width: 90%;
            height: 250px; /* Neenga kettamaari compact height */
            margin: 25px auto;
            border-radius: 20px;
            position: relative;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding-left: 60px;
            border: 1px solid #1a1a1a;
            
            /* IMAGE ADDED HERE */
            /* Inga 'your-image-path.jpg' ku badhula unga image name kudunga */
            background-image: linear-gradient(to right, rgba(0,0,0,0.8), rgba(0,0,0,0.2)), url('your-hero-image.jpg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
        }

        .hero-banner h1 {
            font-size: 32px;
            margin: 0;
            text-transform: uppercase;
            line-height: 1.1;
            z-index: 2;
        }
         .hero-banner h2 {
            font-size: 12px;
            margin: 0;
            text-transform: uppercase;
            line-height:4;
            z-index: 5;
         }

        .hero-banner span { color: var(--neon); }

        /* --- PRODUCT GRID --- */
        .container {
            max-width: 1300px;
            margin: 50px auto;
            padding: 0 20px 100px;
        }

        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 30px;
        }

        /* --- CROP BOX --- */
        .box {
            background: var(--card);
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 20px;
            text-align: center;
            transition: all 0.4s ease;
            cursor: pointer;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .box:hover {
            border-color: var(--neon);
            transform: translateY(-8px);
            box-shadow: 0 10px 30px rgba(0, 255, 0, 0.1);
        }

        .crop-img {
            width: 100%;
            height: 220px; /* Neenga increase panna length */
            border-radius: 12px;
            margin-bottom: 20px;
            object-fit: cover;
            border: 1px solid #1a1a1a;
        }

        .box h3 {
            font-size: 19px;
            margin: 10px 0 20px;
            font-weight: 600;
        }

        .view-btn {
            display: block;
            width: 100%;
            padding: 12px 0;
            border: 2px solid var(--neon);
            color: var(--neon);
            text-decoration: none;
            font-weight: bold;
            border-radius: 8px;
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: 0.3s;
            background: transparent;
        }

        .view-btn:hover {
            background: var(--neon);
            color: #000;
        }
    </style>
</head>
<body>

    <nav>
        <a href="Home.aspx" class="logo">PLANCARE</a>
        <div class="nav-links">
            <a href="Plants.aspx">Plants</a>
            <a href="Seeds.aspx">Seeds</a>
            <a href="Soil.aspx">Soil & Fertilizer</a>
            <a href="Medicine.aspx">Plant Care</a>
        </div>
        <a href="Cart.aspx" class="cart-btn">🛒 My Cart</a>
    </nav>

    <section class="hero-banner">
        <h1>BEST IN CLASS <br><span>FERTILIZERS & MEDICINE</span></h1>
        <h2> because your plants deserve a lil' extra love</h2>
    </section>

    <div class="container">
        <div class="product-grid">

            <div class="box">
                <img src="be.avif" class="crop-img" alt="Beans" onerror="this.style.background='#1a1a1a'">
                <h3>Beans Medicine</h3>
                <a href="MedicineDetails.aspx?crop=Beans" class="view-btn">VIEW</a>
            </div>

            <div class="box">
                <img src="brii.jpg" class="crop-img" alt="Brinjal" onerror="this.style.background='#1a1a1a'">
                <h3>Brinjal Medicine</h3>
                <a href="MedicineDetails.aspx?crop=Brinjal" class="view-btn">VIEW</a>
            </div>

            <div class="box">
                <img src="cab.avif" class="crop-img" alt="Cabbage" onerror="this.style.background='#1a1a1a'">
                <h3>Cabbage Medicine</h3>
                <a href="MedicineDetails.aspx?crop=Cabbage" class="view-btn">VIEW</a>
            </div>

            <div class="box">
                <img src="car.avif" class="crop-img" alt="Carrot" onerror="this.style.background='#1a1a1a'">
                <h3>Carrot Medicine</h3>
                <a href="MedicineDetails.aspx?crop=Carrot" class="view-btn">VIEW</a>
            </div>

            <div class="box">
                <img src="cau.avif" class="crop-img" alt="Cauliflower" onerror="this.style.background='#1a1a1a'">
                <h3>Cauliflower Medicine</h3>
                <a href="MedicineDetails.aspx?crop=Cauliflower" class="view-btn">VIEW</a>
            </div>

            <div class="box">
                <img src="chi.avif" class="crop-img" alt="Chilli" onerror="this.style.background='#1a1a1a'">
                <h3>Chilli Medicine</h3>
                <a href="MedicineDetails.aspx?crop=Chilli" class="view-btn">VIEW</a>
            </div>

            <div class="box">
                <img src="cu.avif" class="crop-img" alt="Cucumber" onerror="this.style.background='#1a1a1a'">
                <h3>Cucumber Medicine</h3>
                <a href="MedicineDetails.aspx?crop=Cucumber" class="view-btn">VIEW</a>
            </div>

            <div class="box">
                <img src="on.avif" class="crop-img" alt="Onion" onerror="this.style.background='#1a1a1a'">
                <h3>Onion Medicine</h3>
                <a href="MedicineDetails.aspx?crop=Onion" class="view-btn">VIEW</a>
            </div>

            <div class="box">
                <img src="ra.avif" class="crop-img" alt="Radish" onerror="this.style.background='#1a1a1a'">
                <h3>Radish Medicine</h3>
                <a href="MedicineDetails.aspx?crop=Radish" class="view-btn">VIEW</a>
            </div>

            <div class="box">
                <img src="ok.avif" class="crop-img" alt="Okra" onerror="this.style.background='#1a1a1a'">
                <h3>Okra Medicine</h3>
                <a href="MedicineDetails.aspx?crop=Okra" class="view-btn">VIEW</a>
            </div>

            <div class="box">
                <img src="po.avif" class="crop-img" alt="Potato" onerror="this.style.background='#1a1a1a'">
                <h3>Potato Medicine</h3>
                <a href="MedicineDetails.aspx?crop=Potato" class="view-btn">VIEW</a>
            </div>

            <div class="box">
                <img src="to.avif" class="crop-img" alt="Tomato" onerror="this.style.background='#1a1a1a'">
                <h3>Tomato Medicine</h3>
                <a href="MedicineDetails.aspx?crop=Tomato" class="view-btn">VIEW</a>
            </div>

        </div>
    </div>

</body>
</html>