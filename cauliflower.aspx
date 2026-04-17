  <%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<script runat="server">
    [System.Web.Services.WebMethod]
    public static string SaveAnalysis(string cropName, string imageName, string disease, string risk)
    {
        try {
            string connString = @"Data Source=.\SQLEXPRESS;Initial Catalog=plantDB;Integrated Security=True;";
            using (SqlConnection conn = new SqlConnection(connString)) {
                string query = "INSERT INTO ScanHistory (CropName, ImageName, DiseaseName, Symptoms) VALUES (@crop,@img,@dis,@risk)";
                using (SqlCommand cmd = new SqlCommand(query, conn)) {
                    cmd.Parameters.AddWithValue("@crop", cropName);
                    cmd.Parameters.AddWithValue("@img", imageName);
                    cmd.Parameters.AddWithValue("@dis", disease);
                    cmd.Parameters.AddWithValue("@risk", "Risk: " + risk);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            return "Success";
        } catch (Exception ex) { return "Error: " + ex.Message; }
    }

    [System.Web.Services.WebMethod]
    public static string PlaceOrder(string medName, string price, string custName, string phone, string addr, string payMethod)
    {
        try {
            string connString = @"Data Source=.\SQLEXPRESS;Initial Catalog=plantDB;Integrated Security=True;";
            using (SqlConnection conn = new SqlConnection(connString)) {
                string query = "INSERT INTO ProductOrders (ProductName, Price, CustomerName, DeliveryAddress, PhoneNumber, PaymentMethod) VALUES (@med, @prc, @name, @addr, @ph, @pm)";
                using (SqlCommand cmd = new SqlCommand(query, conn)) {
                    cmd.Parameters.AddWithValue("@med", medName);
                    cmd.Parameters.AddWithValue("@prc", price);
                    cmd.Parameters.AddWithValue("@name", custName);
                    cmd.Parameters.AddWithValue("@addr", addr);
                    cmd.Parameters.AddWithValue("@ph", phone);
                    cmd.Parameters.AddWithValue("@pm", payMethod);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            return "Success";
        } catch (Exception ex) { return "Error: " + ex.Message; }
    }
</script>


<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PlantCare |Cauliflower Analyzer</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;800&display=swap" rel="stylesheet">
    <style>
        :root { --vibrant-green: #25f900; --bg: #000000; --sidebar: #080808; --card: rgba(255, 255, 255, 0.03); --border: rgba(255, 255, 255, 0.08); --text-muted: #64748b; }
        body, html { margin: 0; padding: 0; min-height: 100vh; font-family: 'Plus Jakarta Sans', sans-serif; background-color: var(--bg); color: white; overflow-x: hidden; }
        
        .dashboard-layout { display: grid; grid-template-columns: 420px 1fr; min-height: 100vh; padding-bottom: 200px; }
        .controls-panel { padding: 30px; background: var(--sidebar); border-right: 1px solid var(--border); display: flex; flex-direction: column; justify-content: center; position: sticky; top: 0; height: 100vh; box-sizing: border-box; }
        .brand-section { position: absolute; top: 30px; left: 30px; }
        
        .upload-area { border: 2px dashed var(--border); border-radius: 20px; height: 350px; width: 100%; display: flex; flex-direction: column; justify-content: center; align-items: center; cursor: pointer; transition: 0.3s; background: rgba(37, 249, 0, 0.02); overflow: hidden; margin-bottom: 20px; }
        .upload-area:hover { border-color: var(--vibrant-green); background: rgba(37, 249, 0, 0.05); }
        #preview { width: 100%; height: 100%; object-fit: cover; display: none; }
        
        .btn-scan { background: var(--vibrant-green); color: black; border: none; padding: 18px; border-radius: 12px; font-weight: 800; cursor: pointer; font-size: 14px; text-transform: uppercase; transition: 0.3s; width: 100%; }
        .btn-scan:hover { transform: translateY(-2px); box-shadow: 0 10px 20px rgba(37, 249, 0, 0.3); }

        .result-panel { padding: 60px; position: relative; }
        .remedy-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; margin-top: 30px; }
        .remedy-card { background: var(--card); border: 1px solid var(--border); padding: 25px; border-radius: 15px; border-top: 3px solid var(--vibrant-green); transition: 0.3s; line-height: 1.6; font-size: 14px; }
        
        .medicine-box { background: rgba(37, 249, 0, 0.05); border: 1px solid var(--vibrant-green); border-radius: 20px; padding: 30px; margin-top: 40px; display: flex; justify-content: space-between; align-items: center; }

        .modal { display: none; position: fixed; inset: 0; background: rgba(0,0,0,0.9); z-index: 1000; align-items: center; justify-content: center; backdrop-filter: blur(10px); padding: 20px; }
        .modal-content { background: #0c0c0c; width: 950px; max-height: 90vh; padding: 40px; border-radius: 25px; border: 1px solid var(--border); display: grid; grid-template-columns: 1fr 1.2fr; gap: 40px; position: relative; overflow-y: auto; }
        
        .modal-cart-icon { position: absolute; top: 25px; right: 70px; cursor: pointer; background: var(--card); padding: 10px; border-radius: 12px; border: 1px solid var(--border); }
        .cart-badge { position: absolute; top: -5px; right: -5px; background: var(--vibrant-green); color: black; font-size: 10px; font-weight: 800; padding: 2px 6px; border-radius: 50%; }

        .success-box { text-align: center; padding: 50px; border: 2px solid var(--vibrant-green); border-radius: 20px; background: rgba(37, 249, 0, 0.05); box-shadow: 0 0 15px rgba(37, 249, 0, 0.2); position: relative; overflow: hidden; animation: glowPulse 2s infinite ease-in-out; }
        @keyframes glowPulse { 0% { box-shadow: 0 0 15px rgba(37, 249, 0, 0.2); border-color: var(--vibrant-green); } 50% { box-shadow: 0 0 30px rgba(37, 249, 0, 0.5); border-color: #fff; } 100% { box-shadow: 0 0 15px rgba(37, 249, 0, 0.2); border-color: var(--vibrant-green); } }
        .success-checkmark { font-size: 80px; color: var(--vibrant-green); display: block; margin-bottom: 20px; animation: popIn 0.5s ease-out forwards; transform: scale(0); }
        @keyframes popIn { to { transform: scale(1); } }

        .footer-tips { position: fixed; bottom: 0; left: 0; right: 0; background: #000; padding: 20px 60px; display: grid; grid-template-columns: repeat(3, 1fr); gap: 30px; border-top: 1px solid var(--border); z-index: 100; box-sizing: border-box; }
        .tip { font-size: 12.5px; color: #ccc; line-height: 1.4; }
        .tip strong { color: var(--vibrant-green); display: block; margin-bottom: 4px; font-size: 14px; letter-spacing: 0.5px; }

        .order-container { background: #0c0c0c; width: 500px; padding: 40px; border-radius: 25px; border: 1px solid var(--border); }
        .order-form input, .order-form select, .order-form textarea { width: 100%; padding: 12px; margin-bottom: 15px; background: #1a1a1a; border: 1px solid var(--border); color: white; border-radius: 8px; box-sizing: border-box; font-family: inherit; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="SM1" runat="server" EnablePageMethods="true" />

        <div class="dashboard-layout">
            <div class="controls-panel">
                <div class="brand-section">
                    <h1 style="color: var(--vibrant-green); margin: 0; font-weight: 800;">PLANTCARE </h1>
                    <p style="font-size: 11px; letter-spacing: 3px; color: var(--text-muted);">Cauliflower ANALYZER UNIT</p>
                </div>

                <div class="upload-area" onclick="document.getElementById('fileInput').click()">
                    <div id="upTxt">📸<br>UPLOAD cauliflower LEAF</div>
                    <input type="file" id="fileInput" hidden onchange="previewImg(this)">
                    <img id="preview">
                </div>
                <button type="button" class="btn-scan" onclick="runAnalysis()">Analyze Specimen</button>
            </div>

            <div class="result-panel">
                <div id="idleText" style="text-align: center; margin-top: 150px; opacity: 0.2;">
                    <h1 style="font-size: 60px; letter-spacing: 15px;">SYSTEM IDLE</h1>
                    <p>Awaiting high-resolution leaf input for cauliflower neural analysis.</p>
                </div>

                <div id="report" style="display: none;">
                    <div id="riskLevel" style="border: 1px solid var(--vibrant-green); padding: 5px 15px; border-radius: 20px; display: inline-block; font-size: 12px; color: var(--vibrant-green); font-weight: 800;">--</div>
                    <h1 id="resDiseaseName" style="font-size: 50px; margin: 15px 0;">--</h1>
                    <div class="remedy-grid" id="remedyContainer"></div>
                    <div class="medicine-box">
                        <div>
                            <p style="color: var(--text-muted); margin: 0; font-size: 11px;">RECOMMENDED MEDICINE</p>
                            <h2 id="medNameLabel" style="margin: 5px 0;">--</h2>
                            <p id="medPriceLabel" style="color: var(--vibrant-green); margin: 0; font-weight: 800;">--</p>
                        </div>
                        <button type="button" class="btn-scan" style="width: auto; padding: 15px 40px;" onclick="openMedModal()">View Details</button>
                    </div>
                </div>
            </div>
        </div>

        <div id="medModal" class="modal">
            <div class="modal-content">
                <div class="modal-cart-icon" onclick="openCartModal()">
                    🛒 <span id="cartCountLabel" class="cart-badge">0</span>
                </div>
                <span style="position: absolute; right: 25px; top: 20px; cursor: pointer; font-size: 24px;" onclick="closeModal('medModal')">✕</span>
                
                <div style="background: #151515; height: 400px; border-radius: 20px; display: flex; align-items: center; justify-content: center; border: 1px solid var(--border); overflow: hidden;">
                    <img id="modalMedImage" src="" style="width: 100%; height: 100%; object-fit: contain; display: block;">
                </div>

                <div>
                    <h1 id="modalMedName" style="margin: 0;">--</h1>
                    <div style="color: gold; margin: 10px 0;">★★★★★ <span style="color: #666; font-size: 12px;">(4.8/5)</span></div>
                    <h2 id="modalPrice" style="color: var(--vibrant-green);">--</h2>
                    <hr style="border: 0; border-top: 1px solid #222; margin: 20px 0;">
                    <p id="modalDesc" style="font-size: 14px; color: #aaa; line-height: 1.6;"></p>
                    <div style="margin-top: 20px; font-size: 13px; color: #888;">
                        <p><strong>Usage:</strong> <span id="modalUsage"></span></p>
                        <p><strong>Dosage:</strong> <span id="modalDosage"></span></p>
                        <p><strong>Crops:</strong> <span id="modalCrops"></span></p>
                        <p><strong>Precautions:</strong> <span id="modalSafety" style="color:#ff4444;"></span></p>
                    </div>
                    <div style="display: flex; gap: 15px; margin-top: 30px;">
                        <button type="button" class="btn-scan" style="background: white;" onclick="addToCart()">Add to Cart</button>
                        <button type="button" class="btn-scan" onclick="openOrderPage()">Buy Now</button>
                    </div>
                </div>
            </div>
        </div>

        <div id="cartModal" class="modal">
            <div class="modal-content" style="display: block; width: 600px;">
                <h2 style="color: var(--vibrant-green);">My Shopping Cart</h2>
                <div id="cartItemsContainer" style="margin: 20px 0; border-top: 1px solid #333;"></div>
                <button type="button" class="btn-scan" onclick="closeModal('cartModal')">Close Cart</button>
            </div>
        </div>

        <div id="orderModal" class="modal">
            <div class="order-container">
                <h2 style="color: var(--vibrant-green); margin-top: 0;">Confirm Order</h2>
                <div class="order-form">
                    <input type="text" id="orderMed" readonly>
                    <input type="text" id="orderPrice" readonly>
                    <input type="text" id="custName" placeholder="Full Name">
                    <input type="text" id="custPhone" placeholder="Phone Number">
                    <textarea id="custAddr" placeholder="Delivery Address"></textarea>
                    <select id="payMethod" onchange="togglePayInput()">
                        <option value="">Select Payment Method</option>
                        <option value="UPI">UPI</option>
                        <option value="PhonePe">PhonePe</option>
                        <option value="Credit Card">Credit Card</option>
                        <option value="Debit Card">Debit Card</option>
                        <option value="COD">Cash on Delivery</option>
                    </select>
                    <input type="text" id="payDetail" placeholder="Enter Payment Details" style="display: none;">
                    <button type="button" class="btn-scan" onclick="placeOrder()">Place Order</button>
                    <p style="text-align: center; cursor: pointer; color: #666; font-size: 12px; margin-top: 15px;" onclick="closeModal('orderModal')">Cancel</p>
                </div>
            </div>
        </div>

          <div id="successModal" class="modal" style="display: none;">
    <div class="success-box">
        <span class="success-checkmark">✔</span>
        <h1 style="color: white; margin: 0 0 10px 0; font-weight: 800;">ORDER PLACED!</h1>
        <p style="color: var(--text-muted); font-size: 16px; margin-bottom: 30px;">
            Your okra medicine order has been confirmed.
        </p>
        <button type="button" class="btn-scan" style="width: auto; padding: 15px 40px;" onclick="goToProducts()">
            Shop More
        </button>
    </div>
</div>

        <div class="footer-tips">
            <div class="tip"><strong>🌱 Healthy Soil</strong>Use compost-rich soil to support tomato growth and increase disease resistance.</div>
            <div class="tip"><strong>💧 Water at Base</strong>Always water tomato plants at the base. Wet leaves are prone to fungal blight.</div>
            <div class="tip"><strong>🔍 Check Under Leaves</strong>Aphids and whiteflies often hide under leaves. Inspect your tomato plants daily.</div>
        </div>
    </form>

    <script>
        let isImageLoaded = false; let currentFileName = ""; let avgColor = {r:0, g:0, b:0}; let cart = []; let bestMatch = null;

        // --- TOMATO DISEASE DATABASE ---
       const DISEASE_DB = [
    { 
        name: "Black Rot", 
        risk: "Critical", 
        color: {r:145, g:130, b:60}, // இலை விளிம்புகளில் மஞ்சள் நிற 'V' வடிவ அடையாளங்கள்
        med: "Streptocycline", 
        price: "₹ 160", 
        image: "images/strptocycline.jpg",
        desc: "A bacterial disease that starts from leaf margins as yellow V-shaped lesions and moves towards the center.",
        usage: "Foliar spray: Target the leaf margins and spread as soon as early signs appear.", 
        dosage: "Mix 1g per 10 Litres of water. Repeat the spray after 15 days.", 
        crops: "Cauliflower, Cabbage, Knol Khol", 
        safety: "Store in a dry place. Wear a mask during mixing and application.",
        remedies: [
            "• Use certified seeds treated with hot water to eliminate internal bacteria.",
            "• Avoid working in the field when plants are wet to prevent mechanical spread.",
            "• Implement a 3-year crop rotation with non-cruciferous crops like legumes."
        ] 
    },
    { 
        name: "Downy Mildew", 
        risk: "High", 
        color: {r:190, g:180, b:140}, // இலையின் அடியில் வெளிர் ஊதா/வெள்ளை பூச்சு
        med: "Metalaxyl", 
        price: "₹ 640", 
        image: "images/mm.jpg",
        desc: "Fungal infection causing yellow spots on the upper leaf surface and white-grey downy growth on the underside.",
        usage: "Protective spray: Focus on the lower canopy and undersides of all leaves.", 
        dosage: "Mix 2.5g per Litre of water. Apply at 10 to 12 day intervals.", 
        crops: "Cauliflower, Broccoli", 
        safety: "Wear protective gloves and eye gear. Keep out of reach of children.",
        remedies: [
            "• Space plants properly to ensure good air circulation and reduce leaf wetness.",
            "• Use drip irrigation to keep the foliage as dry as possible during humid months.",
            "• Remove and burn all crop residues after harvest to prevent spore buildup."
        ] 
    },
    { 
        name: "Alternaria Leaf Spot", 
        risk: "Moderate", 
        color: {r:85, g:65, b:45}, // கருப்பு அல்லது பழுப்பு நிற வட்டப் புள்ளிகள்
        med: "Iprodione", 
        price: "₹ 530", 
        image: "images/ip.jpg",
        desc: "Characterized by target-like concentric rings on leaves, which can also affect and discolor the cauliflower curd.",
        usage: "Foliar spray: Thoroughly cover the leaves and the developing curd.", 
        dosage: "Mix 2ml per Litre of water. Start application when spots first appear.", 
        crops: "Cauliflower, Cabbage, Radish", 
        safety: "Avoid direct contact with skin. Wash hands thoroughly with soap after use.",
        remedies: [
            "• Manage weeds in the field as they can act as secondary hosts for the fungus.",
            "• Harvest the curd promptly once it reaches maturity to avoid fungal infection.",
            "• Practice deep plowing in summer to bury any remaining fungal structures in soil."
        ] 
    },
    { 
        name: "Clubroot", 
        risk: "Critical", 
        color: {r:165, g:155, b:110}, // செடி வாடுதல் மற்றும் வேர்களில் வீக்கம்
        med: "Agricultural Lime", 
        price: "₹ 280", 
        image: "images/al.jpg",
        desc: "A soil-borne pathogen that causes roots to swell into galls, preventing water and nutrient uptake.",
        usage: "Soil amendment: Mix lime into the soil 2-3 weeks before transplanting.", 
        dosage: "Apply 200kg to 400kg per acre depending on the initial soil pH levels.", 
        crops: "Cauliflower, Mustard, Kale", 
        safety: "Can cause skin and eye irritation. Use protective clothing during soil mixing.",
        remedies: [
            "• Increase soil pH to above 7.0 using lime to inhibit the development of the pathogen.",
            "• Improve field drainage to avoid standing water which promotes spore mobility.",
            "• Sanitize farming equipment to prevent moving infected soil between plots."
        ] 
    },
    { 
        name: "Curd Rot (Soft Rot)", 
        risk: "Critical", 
        color: {r:150, g:140, b:80}, // பூப்பகுதி (Curd) அழுகி துர்நாற்றம் வீசுதல்
        med: "Copper Oxychloride", 
        price: "₹ 450", 
        image: "images/co.jpg",
        desc: "Bacteria enter through injuries or insect bites, causing the head to turn brown and rot with a foul smell.",
        usage: "Curd spray: Target the head area specifically during the curd development stage.", 
        dosage: "Mix 3g per Litre of water. Ensure a light, even coating on the curd surface.", 
        crops: "Cauliflower, Broccoli", 
        safety: "Do not spray when flowers are open. Wear a mask to avoid inhaling the dust.",
        remedies: [
            "• Handle curds very carefully during harvest to avoid wounding the tissue.",
            "• Control borers and other insects that create entry wounds for the rot bacteria.",
            "• Avoid harvesting during rainy periods when the bacteria are most active."
        ] 
    },
    { 
        name: "Whip Tail", 
        risk: "Moderate", 
        color: {r:175, g:185, b:100}, // இலைகள் மெலிந்து சாட்டை போல மாறுதல்
        med: "Sodium Molybdate", 
        price: "₹ 340", 
        image: "images/sm.jpg",
        desc: "A physiological disorder caused by Molybdenum deficiency, making leaves long and thin like a whip.",
        usage: "Nutrient spray: Apply as a foliar spray or soil treatment in acidic soils.", 
        dosage: "Mix 1g per Litre of water and spray on seedlings or young plants.", 
        crops: "Cauliflower, Broccoli, Cabbage", 
        safety: "Safe when used as directed. Store away from chemicals and fertilizers.",
        remedies: [
            "• Test your soil pH regularly; whip tail is most common in soils with pH below 5.5.",
            "• Apply lime to neutralize acidic soils, which makes soil Molybdenum more available.",
            "• Use balanced fertilizers and ensure adequate micronutrient levels in the nursery."
        ] 
    }
];
        function previewImg(input) {
            if (input.files && input.files[0]) {
                isImageLoaded = true; currentFileName = input.files[0].name;
                const reader = new FileReader();
                reader.onload = e => {
                    const img = document.getElementById('preview');
                    img.src = e.target.result; img.style.display = 'block';
                    document.getElementById('upTxt').style.display = 'none';
                    const tempImg = new Image(); tempImg.src = e.target.result;
                    tempImg.onload = () => analyzeColor(tempImg);
                };
                reader.readAsDataURL(input.files[0]);
            }
        }

        function analyzeColor(imgElement) {
            const canvas = document.createElement('canvas'); const ctx = canvas.getContext('2d');
            canvas.width = 50; canvas.height = 50; ctx.drawImage(imgElement, 0, 0, 50, 50);
            const data = ctx.getImageData(0, 0, 50, 50).data;
            let r=0, g=0, b=0; for(let i=0; i<data.length; i+=4){ r+=data[i]; g+=data[i+1]; b+=data[i+2]; }
            avgColor = {r: Math.round(r/2500), g: Math.round(g/2500), b: Math.round(b/2500)};
        }

        function runAnalysis() {
            if(!isImageLoaded) return alert("Upload a cauliflower leaf image!");
            let minDistance = 10000;
            DISEASE_DB.forEach(disease => {
                const d = Math.sqrt(Math.pow(disease.color.r - avgColor.r, 2) + Math.pow(disease.color.g - avgColor.g, 2) + Math.pow(disease.color.b - avgColor.b, 2));
                if (d < minDistance) { minDistance = d; bestMatch = disease; }
            });
            showResult(bestMatch);
        }

        function showResult(disease) {
            document.getElementById('idleText').style.display = 'none';
            document.getElementById('report').style.display = 'block';
            document.getElementById('resDiseaseName').innerText = disease.name;
            document.getElementById('riskLevel').innerText = disease.risk;
            document.getElementById('medNameLabel').innerText = disease.med;
            document.getElementById('medPriceLabel').innerText = disease.price;
            document.getElementById('remedyContainer').innerHTML = disease.remedies.map(rem => `<div class="remedy-card">${rem}</div>`).join('');
            PageMethods.SaveAnalysis("Tomato", currentFileName, disease.name, disease.risk);
        }

        function openMedModal() {
            document.getElementById('medModal').style.display = 'flex';
            document.getElementById('modalMedImage').src = bestMatch.image; 
            document.getElementById('modalMedName').innerText = bestMatch.med;
            document.getElementById('modalPrice').innerText = bestMatch.price;
            document.getElementById('modalDesc').innerText = bestMatch.desc;
            document.getElementById('modalUsage').innerText = bestMatch.usage;
            document.getElementById('modalDosage').innerText = bestMatch.dosage;
            document.getElementById('modalCrops').innerText = bestMatch.crops;
            document.getElementById('modalSafety').innerText = bestMatch.safety;
        }

        function addToCart() {
            cart.push({ name: bestMatch.med, price: bestMatch.price, qty: 1 });
            document.getElementById('cartCountLabel').innerText = cart.length;
            alert(bestMatch.med + " added to cart!");
        }

        function openCartModal() {
            document.getElementById('cartModal').style.display = 'flex';
            document.getElementById('cartItemsContainer').innerHTML = cart.map(item => `
                <div style="display:flex; justify-content:space-between; padding:15px; border-bottom:1px solid #222;">
                    <span>🍅 ${item.name}</span>
                    <span>${item.price} (Qty: ${item.qty})</span>
                </div>
            `).join('');
        }

        function togglePayInput() {
            const method = document.getElementById('payMethod').value;
            const detailInput = document.getElementById('payDetail');
            detailInput.style.display = (method && method !== 'COD') ? 'block' : 'none';
        }

        function placeOrder() {
            const method = document.getElementById('payMethod').value;
            const payDetail = document.getElementById('payDetail').value;
            if(!document.getElementById('custName').value || !document.getElementById('custPhone').value) return alert("Fill Name and Phone!");
            if(method !== 'COD' && !payDetail) return alert("Please enter payment details to continue.");
            document.getElementById('orderModal').style.display = 'none';
            document.getElementById('successModal').style.display = 'flex';
        }

        function openOrderPage() {
            closeModal('medModal');
            document.getElementById('orderModal').style.display = 'flex';
            document.getElementById('orderMed').value = bestMatch.med;
            document.getElementById('orderPrice').value = bestMatch.price;
        }

        function closeModal(id) { document.getElementById(id).style.display = 'none'; }
        function goToProducts() {
    window.location.href = "paymed.aspx"; // இங்கு உங்கள் தயாரிப்பு பக்கத்தின் பெயரை கொடுக்கவும்
}
    </script>
</body>
</html>