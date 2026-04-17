     <%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.Web.Services" %>

<script runat="server">
    [WebMethod]
    // Added pMethod parameter for the database
    public static string SaveOrder(string pName, string pPrice, string cName, string cAddr, string cPhone, string pMethod)
    {
        // SQL Connection String - PlantDB
        string connString = @"Data Source=.\SQLEXPRESS;Initial Catalog=PlantDB;Integrated Security=True";
        
        try
        {
            using (SqlConnection conn = new SqlConnection(connString))
            {
                // Updated query to include PaymentMethod
                string query = "INSERT INTO ProductOrders (ProductName, Price, CustomerName, DeliveryAddress, PhoneNumber, PaymentMethod) VALUES (@pName, @pPrice, @cName, @cAddr, @cPhone, @pMethod)";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@pName", pName);
                    cmd.Parameters.AddWithValue("@pPrice", pPrice);
                    cmd.Parameters.AddWithValue("@cName", cName);
                    cmd.Parameters.AddWithValue("@cAddr", cAddr);
                    cmd.Parameters.AddWithValue("@cPhone", cPhone);
                    cmd.Parameters.AddWithValue("@pMethod", pMethod);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                    return "Success";
                }
            }
        }
        catch (Exception ex)
        {
            return "Server Error: " + ex.Message;
        }
    }
</script>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PLANTCARE | Modern Agri Store</title>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary-black: #0F1212;
            --secondary-black: #1A1A1A;
            --vibrant-green: #25F900;
            --white: #FFFFFF;
            --gray-text: #BDBDBD;
            --border-gray: #333333;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--primary-black);
            margin: 0;
            color: var(--white);
            overflow-x: hidden;
        }

        header {
            background-color: var(--primary-black);
            padding: 1rem 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid var(--border-gray);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        header h1 { color: var(--vibrant-green); margin: 0; font-size: 1.5rem; letter-spacing: 2px; cursor: pointer; }
        .cart-icon { position: relative; color: var(--vibrant-green); font-size: 1.2rem; cursor: pointer; }
        .cart-count { position: absolute; top: -10px; right: -10px; background: red; color: white; font-size: 0.7rem; padding: 3px 6px; border-radius: 50%; display: none; }

        .hero {
            background: linear-gradient(rgba(0,0,0,0.7), rgba(0,0,0,0.9)), url('https://images.unsplash.com/photo-1464226184884-fa280b87c399?q=80&w=2070');
            background-size: cover;
            background-position: center;
            height: 50vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            border-bottom: 1px solid var(--border-gray);
        }

        .hero-content {
            padding: 30px;
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(8px);
            border-radius: 20px;
            border: 1px solid rgba(255,255,255,0.1);
        }

        .hero-content h2 { font-size: 2.5rem; margin: 0; font-weight: 800; color: var(--white); text-transform: uppercase; }
        .hero-content h2 span { color: var(--vibrant-green); font-size: 3.2rem; display: block; margin-top: 10px; }
        .hero-content p { color: var(--gray-text); font-size: 0.9rem; margin-top: 15px; letter-spacing: 3px; font-weight: 300; }

        .container { max-width: 1200px; margin: 0 auto; padding: 20px; }

        .grid-container {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            padding: 20px 0;
        }

        .card {
            background: var(--secondary-black);
            border-radius: 10px;
            padding: 12px;
            text-align: center;
            border: 1px solid var(--border-gray);
            transition: 0.3s;
            cursor: pointer;
        }

        .card:hover { border-color: var(--vibrant-green); transform: translateY(-5px); }

        .img-box {
            width: 100%; height: 220px; background: #FFFFFF; border-radius: 8px; margin-bottom: 10px;
            display: flex; align-items: center; justify-content: center; padding: 10px; box-sizing: border-box;
        }
        .img-box img { max-width: 100%; max-height: 100%; object-fit: contain; }

        .btn {
            display: inline-block; padding: 12px; background: var(--vibrant-green); color: #000;
            text-decoration: none; border-radius: 6px; font-weight: bold; border: none; cursor: pointer;
            width: 100%; transition: 0.3s; font-size: 0.95rem; text-align: center;
        }
        .btn-secondary { background: #333; color: #fff; }

        #category-view, #detail-view, #order-view, #success-view, #cart-view { display: none; }

        .details-wrapper { display: flex; gap: 30px; background: var(--secondary-black); padding: 40px; border-radius: 15px; }
        .details-img-area { flex: 1; height: 400px; background: #fff; border-radius: 8px; overflow: hidden; display: flex; align-items: center; justify-content: center; padding: 15px; }
        .details-info-area { flex: 1.5; }
        .price-tag { color: var(--vibrant-green); font-size: 2.5rem; font-weight: bold; margin: 10px 0; display: block; }
        
        .info-section { margin-bottom: 20px; border-bottom: 1px solid #333; padding-bottom: 15px; }
        .info-section h4 { color: var(--vibrant-green); text-transform: uppercase; margin-bottom: 5px; font-size: 0.85rem; }
        .info-section p { color: var(--gray-text); margin: 0; font-size: 0.9rem; line-height: 1.6; }

        .order-box { max-width: 480px; margin: 0 auto; background: var(--secondary-black); padding: 30px; border-radius: 12px; border: 1px solid var(--border-gray); }
        input, textarea, select { width: 100%; padding: 12px; margin: 10px 0; background: #222; border: 1px solid var(--border-gray); color: #fff; border-radius: 5px; box-sizing: border-box; }
        
        .payment-section { margin-top: 15px; text-align: left; }
        .payment-section label { color: var(--vibrant-green); font-size: 0.8rem; text-transform: uppercase; font-weight: bold; }

        .back-nav { margin-bottom: 20px; display: none; }

        .success-box { 
            text-align: center; 
            padding: 50px; 
            border: 1px solid var(--vibrant-green); 
            border-radius: 15px; 
            background: rgba(37, 249, 0, 0.05); 
            max-width: 500px; 
            margin: 40px auto; 
            position: relative;
            overflow: hidden;
            box-shadow: 0 0 20px rgba(37, 249, 0, 0.2);
        }

        .success-box::after {
            content: "";
            position: absolute;
            top: -100%;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(transparent, var(--vibrant-green), transparent);
            opacity: 0.3;
            animation: scanLine 3s linear infinite;
        }

        @keyframes scanLine {
            0% { top: -100%; }
            100% { top: 100%; }
        }

        .success-box i { 
            font-size: 5rem; 
            color: var(--vibrant-green); 
            margin-bottom: 20px; 
            display: block; 
            text-shadow: 0 0 15px var(--vibrant-green);
        }

        .success-box h2 { letter-spacing: 4px; font-weight: 800; margin-bottom: 10px; }
        .success-box p { color: var(--gray-text); margin-bottom: 25px; font-family: 'Courier New', monospace; }
       
        .cart-item { display: flex; justify-content: space-between; align-items: center; background: var(--secondary-black); padding: 15px; margin-bottom: 10px; border-radius: 8px; border-left: 4px solid var(--vibrant-green); }
    </style>
</head>
<body>

<header>
    <h1 onclick="showHome()">PLANTCARE</h1>
    <div class="cart-icon" onclick="showCart()"><i class="fas fa-shopping-cart"></i><span class="cart-count" id="cart-count">0</span></div>
</header>

<div class="hero" id="hero-section">
    <div class="hero-content">
        <h2>BEST IN CLASS</h2>
        <span>FERTILIZERS & MEDICINE</span>
        <p>GIVE YOUR PLANTS THE LOVE THEY DESERVE</p>
    </div>
</div>

<div class="container">
    <div id="back-btn-container" class="back-nav">
        <button class="btn btn-secondary" style="width: auto;" onclick="showHome()"><i class="fas fa-arrow-left"></i> Back</button>
    </div>

    <div id="home-view">
        <div class="grid-container">
            <div class="card" onclick="showCategory('Fungicide')">
                <div class="img-box"><img src="category/fungicide.jpg" alt="Fungicide"></div>
                <h3>Fungicide</h3>
                <button class="btn btn-secondary">View Details</button>
            </div>
            <div class="card" onclick="showCategory('Insecticide')">
                <div class="img-box"><img src="category/insec.png" alt="Insecticide"></div>
                <h3>Insecticide</h3>
                <button class="btn btn-secondary">View Details</button>
            </div>
            <div class="card" onclick="showCategory('Bactericide')">
                <div class="img-box"><img src="category/bact.png" alt="Bactericide"></div>
                <h3>Bactericide</h3>
                <button class="btn btn-secondary">View Details</button>
            </div>
            <div class="card" onclick="showCategory('Organic Remedies')">
                <div class="img-box"><img src="category/or.png " alt="Organic Remedies"></div>
                <h3>Organic Remedies</h3>
                <button class="btn btn-secondary">View Details</button>
            </div>
            <div class="card" onclick="showCategory('Growth Boosters')">
                <div class="img-box"><img src="category/gro.png" alt="Growth Boosters"></div>
                <h3>Growth Boosters</h3>
                <button class="btn btn-secondary">View Details</button>
            </div>
            <div class="card" onclick="showCategory('General Protection')">
                <div class="img-box"><img src="category/gp.png" alt="General Protection"></div>
                <h3>General Protection</h3>
                <button class="btn btn-secondary">View Details</button>
            </div>
        </div>
    </div>

    <div id="category-view">
        <h2 id="cat-title" style="border-left: 5px solid var(--vibrant-green); padding-left: 10px;">Products</h2>
        <div class="grid-container" id="product-list"></div>
    </div>

    <div id="detail-view">
        <div class="details-wrapper">
            <div class="details-img-area"><img id="det-img" src=""></div>
            <div class="details-info-area">
                <h2 id="det-name" style="font-size: 2.5rem; margin:0;"></h2>
                <span class="price-tag" id="det-price"></span>
                <div class="info-section">
                    <h4>Usage:</h4>
                    <p id="det-usage"></p>
                </div>
                <div class="info-section">
                    <h4>Dosage:</h4>
                    <p id="det-dosage"></p>
                </div>
                <div class="info-section">
                    <h4>Routine:</h4>
                    <p id="det-routine"></p>
                </div>
                <div class="info-section">
                    <h4>Suitable Crops:</h4>
                    <p id="det-crops"></p>
                </div>
                <div style="display:flex; gap:15px; margin-top:30px;">
                    <button class="btn btn-secondary" id="add-to-cart-btn">Add to Cart</button>
                    <button class="btn" id="buy-now-btn">Buy Now</button>
                </div>
            </div>
        </div>
    </div>

    <div id="cart-view">
        <h2 style="border-left: 5px solid var(--vibrant-green); padding-left: 10px;">My Shopping Cart</h2>
        <div id="cart-items-list"></div>
        <button class="btn btn-secondary" style="width:auto; margin-top:20px;" onclick="showHome()">Continue Shopping</button>
    </div>

    <div id="order-view">
        <div class="order-box">
            <h3 style="text-align:center;">Confirm Order</h3>
            <input type="text" id="order-med-name" readonly>
            <input type="text" id="order-med-price" readonly style="color:var(--vibrant-green); font-weight:bold;">
            <input type="text" id="cust-name" placeholder="Enter Your Name" required>
            <textarea id="cust-address" placeholder="Enter Delivery Address" rows="3" required></textarea>
            <input type="tel" id="cust-phone" placeholder="Enter Phone Number (10 Digits)" maxlength="10" required>
            
            <div class="payment-section">
    <label>Select Payment Method</label>
    <select id="payment-method" onchange="togglePaymentDetails()">
        <option value="Cash on Delivery">Cash on Delivery</option>
        <option value="UPI / Online Payment">UPI / Online Payment</option>
        <option value="Credit/Debit Card">Credit / Debit Card</option>
    </select>

    <div id="upi-details" style="display:none; margin-top:10px;">
        <input type="text" id="upi-id" placeholder="Enter UPI ID (e.g., name@okaxis)">
    </div>

    <div id="card-details" style="display:none; margin-top:10px;">
        <input type="text" id="card-num" placeholder="16-Digit Card Number" maxlength="16">
        <div style="display:flex; gap:10px;">
            <input type="text" id="card-exp" placeholder="MM/YY" style="flex:1;">
            <input type="password" id="card-cvv" placeholder="CVV" maxlength="3" style="flex:1;">
        </div>
    </div>
</div>

            <button class="btn" onclick="placeOrder()">Place Order</button>
        </div>
    </div>

    <div id="success-view">
    <div class="success-box">
        <i class="fas fa-check-circle"></i>
        <h2>ORDER PLACED SUCCESSFULLY</h2>
        <p>Your items will be delivered soon.</p>
        
        <div style="display:flex; gap:15px; justify-content:center; margin-top:20px;">
            <button class="btn" style="width:auto; padding:12px 25px;" onclick="showHome()">Shop More</button>
            <button class="btn btn-secondary" style="width:auto; padding:12px 25px;" onclick="window.location.href='home2.aspx'">Home</button>
        </div>
    </div>
</div>

<script>
    const productImages = {
        'Mancozeb': 'image fun/mancozeb.webp', 'Carbendazim': 'image fun/car.webp',
        'Copper Oxychloride': 'image fun/copperch.webp', 'Metalaxyl': 'image fun/meta.webp',
        'Chlorothalonil': 'image fun/chloro.jpg', 'Azoxystrobin': 'image fun/azoxy.jpg',
        'Imidacloprid': 'images insec/imidacloprid.jpg', 'Acetamiprid': 'images insec/acetamiprid.jpg',
        'Chlorpyrifos': 'images insec/chlorpyrifos.jpg', 'Cypermethrin': 'images insec/cypermethrin.jpg',
        'Malathion': 'images insec/download.jpg', 'Dimethoate': 'images insec/dimethoate.jpg',
        'Streptocycline': 'images bac/strptocycline.jpg', 'Copper Hydroxide': 'images bac/copper hydroxide.jpg',
        'Bordeaux Mixture': 'images bac/bordeaux mixture.jpg', 'Kasugamycin': 'images bac/kasugamcin.jpg',
        'Oxytetracycline': 'images bac/oxytetracycline.jpg', 'Streptomycin Sulphate': 'images bac/streptomycin sulphate.jpg',
        'Neem Oil': 'images or/neem_oil.jpg', 'Panchagavya': 'images or/panchagavya.jpg',
        'Garlic Spray': 'images or/garlic_spray.jpg', 'Buttermilk Spray': 'images or/buttermilk.jpg',
        'Neem Cake Solution': 'images or/neem cake.jpg', 'Chilli-Garlic Spray': 'images or/Gemini_Generated_Image_n6twukn6twukn6tw.png',
        'Humic Acid': 'images g/humic_acid.jpg', 'Seaweed Extract': 'images g/seaweed.jpg',
        'NPK Liquid': 'images g/npk.jpg', 'Amino Acid Spray': 'images g/amino.jpg',
        'Micronutrient Mix': 'images g/mis.jpg', 'Calcium Fertilizer': 'images g/calcium.jpg',
        'Trichoderma': 'images ge/tri.jpg', 'Pseudomonas': 'images ge/pse.jpg',
        'Sticky Traps': 'images ge/sti.jpg', 'Yellow Sticky Cards': 'images ge/card.jpg', 
        'Shade Net': 'images ge/net.jpg', 'Mulching Sheet': 'images ge/sheet.jpg'
    };

    const medicineDetails = {
        'Mancozeb': { usage: 'Leaf spot and blight control', dosage: '2g per Litre', routine: 'Weekly spray', crops: 'Tomato, Potato' },
        'Carbendazim': { usage: 'Systemic fungicide for wilt', dosage: '1g per Litre', routine: '15 days once', crops: 'Grapes, Chillies' },
        'Copper Oxychloride': { usage: 'Fungal & bacterial protection', dosage: '3g per Litre', routine: 'During monsoon', crops: 'Citrus, Coffee' },
        'Metalaxyl': { usage: 'Downy mildew control', dosage: '2g per Litre', routine: 'Early morning spray', crops: 'Mustard, Maize' },
        'Chlorothalonil': { usage: 'Broad spectrum protection', dosage: '2g per Litre', routine: '10 days interval', crops: 'Groundnut, Vegetable' },
        'Azoxystrobin': { usage: 'Advanced powdery mildew cure', dosage: '1ml per Litre', routine: 'Evening spray', crops: 'Cucumber, Mango' },
        'Imidacloprid': { usage: 'Sucking pest control', dosage: '0.5ml per Litre', routine: 'Bi-weekly', crops: 'Cotton, Okra' },
        'Acetamiprid': { usage: 'Whitefly & aphid control', dosage: '1g per 2 Litre', routine: 'Spray on leaves', crops: 'Cabbage, Brinjal' },
        'Chlorpyrifos': { usage: 'Termite and soil pest control', dosage: '2ml per Litre', routine: 'Soil drenching', crops: 'Sugarcane, Paddy' },
        'Cypermethrin': { usage: 'Fruit & shoot borer control', dosage: '1ml per Litre', routine: 'As needed', crops: 'Brinjal, Bhindi' },
        'Malathion': { usage: 'General insect repellent', dosage: '2ml per Litre', routine: 'Weekly spray', crops: 'Fruits, Vegetables' },
        'Dimethoate': { usage: 'Systemic insecticide for mites', dosage: '1.5ml per Litre', routine: 'Morning spray', crops: 'Onion, Garlic' },
        'Streptocycline': { usage: 'Bacterial leaf blight cure', dosage: '6g in 60L water', routine: 'Bi-weekly', crops: 'Paddy, Pomegranate' },
        'Copper Hydroxide': { usage: 'Effective bacterial protection', dosage: '2g per Litre', routine: 'Once in 10 days', crops: 'Coffee, Pepper' },
        'Bordeaux Mixture': { usage: 'Traditional disease prevention', dosage: '1% Solution', routine: 'Before monsoon', crops: 'Coconut, Arecanut' },
        'Kasugamycin': { usage: 'Blast and bacterial control', dosage: '2ml per Litre', routine: 'Early stage', crops: 'Rice, Vegetables' },
        'Oxytetracycline': { usage: 'Systemic bacterial cure', dosage: '1g per 10 Litre', routine: 'Spray or Drench', crops: 'Flowers, Fruit crops' },
        'Streptomycin Sulphate': { usage: 'Strong bacterial protection', dosage: '1g per 5 Litre', routine: 'Need based', crops: 'Tobacco, Grapes' },
        'Neem Oil': { usage: 'Organic pest repellent', dosage: '5ml per Litre', routine: 'Bi-weekly', crops: 'All Plants' },
        'Panchagavya': { usage: 'Growth promoter & immunity', dosage: '30ml per Litre', routine: '15 days once', crops: 'All Organic crops' },
        'Garlic Spray': { usage: 'Natural insect repellent', dosage: '10ml per Litre', routine: 'Weekly spray', crops: 'Kitchen garden' },
        'Buttermilk Spray': { usage: 'Fungal & Virus prevention', dosage: '50ml per Litre', routine: 'Morning spray', crops: 'Chilli, Tomato' },
        'Neem Cake Solution': { usage: 'Soil health & Nematode control', dosage: '1kg in 10L water', routine: 'Soil application', crops: 'Base of plant' },
        'Chilli-Garlic Spray': { usage: 'Strong pest repellent', dosage: '10ml per Litre', routine: 'Need based', crops: 'Small gardens' },
        'Humic Acid': { usage: 'Root development & soil health', dosage: '5ml per Litre', routine: 'Soil drenching', crops: 'All crops' },
        'Seaweed Extract': { usage: 'Nutrient absorption booster', dosage: '2ml per Litre', routine: '15 days once', crops: 'Fruits, Flowers' },
        'NPK Liquid': { usage: 'Balanced foliar nutrition', dosage: '5ml per Litre', routine: 'Active growth stage', crops: 'Paddy, Wheat' },
        'Amino Acid Spray': { usage: 'Protein booster for plants', dosage: '2ml per Litre', routine: 'Flowering stage', crops: 'Mango, Citrus' },
        'Micronutrient Mix': { usage: 'Iron, Zinc, Boron supply', dosage: '2g per Litre', routine: 'Monthly spray', crops: 'Yellowing leaves' },
        'Calcium Fertilizer': { usage: 'Fruit quality & strength', dosage: '3g per Litre', routine: 'Fruit setting stage', crops: 'Tomato, Apple' },
        'Trichoderma': { usage: 'Bio-fungicide for soil', dosage: '10g per Litre', routine: 'Soil application', crops: 'Root rot prevention' },
        'Pseudomonas': { usage: 'Bio-bactericide agent', dosage: '10ml per Litre', routine: 'Root dipping', crops: 'Vegetable seedlings' },
        'Sticky Traps': { usage: 'Monitoring flying pests', dosage: '10 traps per acre', routine: 'Permanent fix', crops: 'Greenhouse, Farm' },
        'Yellow Sticky Cards': { usage: 'Attracts aphids & whiteflies', dosage: '5 cards per plot', routine: 'Replace when full', crops: 'Garden plants' },
        'Shade Net': { usage: 'Heat & light protection', dosage: 'As per area', routine: 'Permanent setup', crops: 'Nurseries' },
        'Mulching Sheet': { usage: 'Weed control & moisture', dosage: 'Spread on soil', routine: 'Pre-planting', crops: 'Strawberry, Melons' }
    };

    const data = {
        'Fungicide': ['Mancozeb', 'Carbendazim', 'Copper Oxychloride', 'Metalaxyl', 'Chlorothalonil', 'Azoxystrobin'],
        'Insecticide': ['Imidacloprid', 'Acetamiprid', 'Chlorpyrifos', 'Cypermethrin', 'Malathion', 'Dimethoate'],
        'Bactericide': ['Streptocycline', 'Copper Hydroxide', 'Bordeaux Mixture', 'Kasugamycin', 'Oxytetracycline', 'Streptomycin Sulphate'],
        'Organic Remedies': ['Neem Oil', 'Panchagavya', 'Garlic Spray', 'Buttermilk Spray', 'Neem Cake Solution', 'Chilli-Garlic Spray'],
        'Growth Boosters': ['Humic Acid', 'Seaweed Extract', 'NPK Liquid', 'Amino Acid Spray', 'Micronutrient Mix', 'Calcium Fertilizer'],
        'General Protection': ['Trichoderma', 'Pseudomonas', 'Sticky Traps', 'Yellow Sticky Cards', 'Shade Net', 'Mulching Sheet']
    };

    const getCartKey = () => 'cart_varshini';

    function hideAll() {
        ['home-view', 'category-view', 'detail-view', 'order-view', 'success-view', 'hero-section', 'cart-view'].forEach(id => {
            const el = document.getElementById(id); if(el) el.style.display = 'none';
        });
        document.getElementById('back-btn-container').style.display = 'block';
    }

    function showHome() {
        hideAll();
        document.getElementById('home-view').style.display = 'block';
        document.getElementById('hero-section').style.display = 'flex';
        document.getElementById('back-btn-container').style.display = 'none';
    }

    function showCategory(cat) {
        hideAll();
        const list = document.getElementById('product-list');
        document.getElementById('cat-title').innerText = cat;
        list.innerHTML = '';
        data[cat].forEach(med => {
            const price = "₹" + (Math.floor(Math.random() * 300) + 200);
            list.innerHTML += `<div class="card" onclick="showDetails('${med}', '${price}')">
                <div class="img-box"><img src="${productImages[med] || 'placeholder.jpg'}"></div>
                <h3>${med}</h3>
                <p style="color:var(--vibrant-green); font-weight:bold;">${price}</p>
                <button class="btn btn-secondary">View Details</button>
            </div>`;
        });
        document.getElementById('category-view').style.display = 'block';
    }

    function showDetails(name, price) {
        hideAll();
        document.getElementById('det-name').innerText = name;
        document.getElementById('det-price').innerText = price;
        document.getElementById('det-img').src = productImages[name] || 'placeholder.jpg';
        
        const m = medicineDetails[name] || { usage: 'TBD', dosage: 'TBD', routine: 'TBD', crops: 'TBD' };
        document.getElementById('det-usage').innerText = m.usage;
        document.getElementById('det-dosage').innerText = m.dosage;
        document.getElementById('det-routine').innerText = m.routine;
        document.getElementById('det-crops').innerText = m.crops;

        document.getElementById('buy-now-btn').onclick = () => goToOrder(name, price);
        document.getElementById('add-to-cart-btn').onclick = () => addToCart(name, price);
        document.getElementById('detail-view').style.display = 'block';
    }

    function goToOrder(name, price) {
        hideAll();
        document.getElementById('order-med-name').value = name;
        document.getElementById('order-med-price').value = price;
        document.getElementById('order-view').style.display = 'block';
    }

    function placeOrder() {
        const pName = document.getElementById('order-med-name').value;
        const pPrice = document.getElementById('order-med-price').value;
        const cName = document.getElementById('cust-name').value;
        const cAddr = document.getElementById('cust-address').value;
        const cPhone = document.getElementById('cust-phone').value;
        const pMethod = document.getElementById('payment-method').value;

        if(!/^[0-9]{10}$/.test(cPhone)) {
            alert("Enter 10-digit Phone Number!"); return;
        }

        if(!cName || !cAddr) {
            alert("Please fill all fields!"); return;
        }

        fetch(window.location.pathname + '/SaveOrder', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ pName, pPrice, cName, cAddr, cPhone, pMethod })
        })
        .then(res => res.json())
        .then(data => {
            if (data.d === "Success") {
                hideAll();
                document.getElementById('back-btn-container').style.display = 'none';
                document.getElementById('success-view').style.display = 'block';
            } else {
                alert(data.d);
            }
        })
        .catch(err => {
            console.error(err);
            alert("Failed to connect to server. Check web.config!");
        });
    }

    function addToCart(name, price) {
        let cart = JSON.parse(localStorage.getItem(getCartKey())) || [];
        cart.push({ id: Date.now(), name, price });
        localStorage.setItem(getCartKey(), JSON.stringify(cart));
        updateCartCount();
        alert(name + " added to cart!");
    }

    function updateCartCount() {
        let cart = JSON.parse(localStorage.getItem(getCartKey())) || [];
        const el = document.getElementById('cart-count');
        el.innerText = cart.length;
        el.style.display = cart.length > 0 ? 'block' : 'none';
    }

    function showCart() {
        hideAll();
        const list = document.getElementById('cart-items-list');
        list.innerHTML = '';
        let cart = JSON.parse(localStorage.getItem(getCartKey())) || [];
        cart.forEach(item => {
            list.innerHTML += `<div class="cart-item">
                <span>${item.name} - ${item.price}</span>
                <i class="fas fa-trash" style="color:red; cursor:pointer;" onclick="removeItem(${item.id})"></i>
            </div>`;
        });
        document.getElementById('cart-view').style.display = 'block';
    }

    function removeItem(id) {
        let cart = JSON.parse(localStorage.getItem(getCartKey())).filter(i => i.id !== id);
        localStorage.setItem(getCartKey(), JSON.stringify(cart));
        updateCartCount();
        showCart();
    }

    updateCartCount();
    function togglePaymentDetails() {
    const method = document.getElementById('payment-method').value;
    const upiDiv = document.getElementById('upi-details');
    const cardDiv = document.getElementById('card-details');

    // ஆரம்பத்தில் இரண்டையும் மறைத்துவிடவும்
    upiDiv.style.display = 'none';
    cardDiv.style.display = 'none';

    if (method === "UPI / Online Payment") {
        upiDiv.style.display = 'block';
    } else if (method === "Credit/Debit Card") {
        cardDiv.style.display = 'block';
    }
}
</script>
</body>
</html>