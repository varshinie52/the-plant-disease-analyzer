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
    <title>PlantCare|Chilli Analyzer</title>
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
                    <h1 style="color: var(--vibrant-green); margin: 0; font-weight: 800;">PLANTCARE</h1>
                    <p style="font-size: 11px; letter-spacing: 3px; color: var(--text-muted);">CHILLI ANALYZER UNIT</p>
                </div>

                <div class="upload-area" onclick="document.getElementById('fileInput').click()">
                    <div id="upTxt">📸<br>UPLOAD CHILLI LEAF</div>
                    <input type="file" id="fileInput" hidden onchange="previewImg(this)">
                    <img id="preview">
                </div>
                <button type="button" class="btn-scan" onclick="runAnalysis()">Analyze Specimen</button>
            </div>

            <div class="result-panel">
                <div id="idleText" style="text-align: center; margin-top: 150px; opacity: 0.2;">
                    <h1 style="font-size: 60px; letter-spacing: 15px;">SYSTEM IDLE</h1>
                    <p>Awaiting high-resolution leaf input for chilli neural analysis.</p>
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

      const DISEASE_DB = [
    { 
        name: "Chilli Anthracnose", 
        risk: "Critical", 
        color: {r:75, g:50, b:40}, // மிளகாய் பழங்களில் கரும் பழுப்பு நிற காயங்கள்
        med: "Azoxystrobin", 
        price: "₹ 780", 
        image: "images/azoxy.jpg",
        desc: "Also known as fruit rot, it causes dark sunken lesions on chilli fruits and leaves, especially during warm, wet periods.",
        usage: "Foliar spray: Spray thoroughly on fruits and leaves during the early stages of infection.", 
        dosage: "Mix 1ml per Litre of water. Repeat every 12 days if humidity remains high.", 
        crops: "Chilli, Bell Pepper", 
        safety: "Wear protective clothing. Do not spray near open water bodies or ponds.",
        remedies: [
            "• Use disease-free seeds and treat them with fungicides before sowing to prevent early infection.",
            "• Deep ploughing in summer to destroy soil-borne fungal spores from previous cycles.",
            "• Rotate chilli with non-solanaceous crops like pulses to break the disease cycle."
        ] 
    },
    { 
        name: "Leaf Curl Virus", 
        risk: "Critical", 
        color: {r:150, g:160, b:90}, // இலைகள் மேல்நோக்கி சுருங்குதல் (Yellowish-green Curl)
        med: "Diafenthiuron", 
        price: "₹ 540", 
        image: "images/df.webp",
        desc: "Transmitted by whiteflies, causing leaves to curl upward, become stunted, and results in severe yield loss.",
        usage: "Vector control spray: Target the undersides of leaves where whiteflies primarily live.", 
        dosage: "Mix 1g per Litre of water. Apply at 15-day intervals to control insect spread.", 
        crops: "Chilli, Tomato, Papaya", 
        safety: "Spray in the early evening to protect beneficial pollinating insects like bees.",
        remedies: [
            "• Set up yellow sticky traps (10 per acre) to monitor and catch the whitefly vectors.",
            "• Immediately uproot and burn virus-infected plants to prevent further spread in the field.",
            "• Use reflective mulches (Silver/Black) to repel the whitefly vectors during early growth."
        ] 
    },
    { 
        name: "Powdery Mildew", 
        risk: "Moderate", 
        color: {r:200, g:200, b:200}, // இலைகளின் அடியில் வெள்ளை மாவு போன்ற பூச்சு
        med: "Dinocap", 
        price: "₹ 320", 
        image: "images/d.jpg",
        desc: "Fungal infection creating a white powdery growth on the undersides of leaves, leading to leaf drop.",
        usage: "Coverage spray: Ensure both sides of the leaves are completely covered with the spray solution.", 
        dosage: "Mix 1ml per Litre of water. Apply immediately when the first white symptoms appear.", 
        crops: "Chilli, Pea, Okra", 
        safety: "Avoid inhalation of the spray mist. Store the container away from direct heat sources.",
        remedies: [
            "• Improve sunlight penetration by maintaining proper plant density and removing lower weeds.",
            "• Dust with fine sulfur in the early morning when dew is present on the foliage.",
            "• Avoid excessive nitrogen fertilizers which promote succulent growth prone to mildew."
        ] 
    },
    { 
        name: "Chilli Cercospora", 
        risk: "Moderate", 
        color: {r:110, g:90, b:70}, // சாம்பல் மையத்துடன் கூடிய வட்ட வடிவ பழுப்பு புள்ளிகள்
        med: "Dithane M-45", 
        price: "₹ 260", 
        image: "images/di.jpg",
        desc: "Causes circular brown spots with light gray centers on leaves, leading to extensive defoliation.",
        usage: "Protective spray: Apply as soon as spots are noticed on the lower older leaves.", 
        dosage: "Mix 2.5g per Litre of water. Repeat the application after 10 to 14 days.", 
        crops: "Chilli, Bell Pepper", 
        safety: "Wash hands thoroughly with soap after use. Use a protective face mask while mixing.",
        remedies: [
            "• Collect and destroy fallen leaves regularly to reduce the source of fungal infection.",
            "• Provide support (Staking) to plants to keep the lower foliage away from moist soil.",
            "• Avoid high-density planting to ensure good air circulation within the crop canopy."
        ] 
    },
    { 
        name: "Fusarium Wilt", 
        risk: "High", 
        color: {r:130, g:120, b:60}, // செடி மஞ்சள் நிறமாகி வாடுதல்
        med: "Carbendazim", 
        price: "₹ 410", 
        image: "images/carr.jpg",
        desc: "Soil-borne fungus that blocks the plant's vascular system, causing the chilli plant to wilt and die.",
        usage: "Soil drenching: Pour the solution around the base of the infected and surrounding plants.", 
        dosage: "Mix 2g per Litre of water. Drench approximately 250ml of solution per plant.", 
        crops: "Chilli, Brinjal, Tomato", 
        safety: "Non-corrosive but avoid skin contact. Wear rubber boots during drenching.",
        remedies: [
            "• Treat the soil with bio-agents like Trichoderma viride before transplanting seedlings.",
            "• Maintain a neutral soil pH (6.5-7.0) by adding lime if the soil is too acidic.",
            "• Ensure excellent field drainage to prevent waterlogging, which favors wilt fungi."
        ] 
    },
    { 
        name: "Damping Off", 
        risk: "Critical", 
        color: {r:80, g:70, b:50}, // நாற்றுகள் வேர் அழுகி விழுதல் (Soil-line Rot)
        med: "Metalaxyl 35%", 
        price: "₹ 590", 
        image: "images/mm.jpg",
        desc: "Attacks young seedlings at the soil line in nurseries, causing them to collapse and die rapidly.",
        usage: "Nursery bed treatment: Spray or drench the soil beds at the first sign of seedling fall.", 
        dosage: "Mix 2g per Litre of water for thorough soil drenching in the nursery.", 
        crops: "Chilli, Cabbage, Cauliflower", 
        safety: "Handle with care in confined nursery spaces. Store in a dry, locked place.",
        remedies: [
            "• Always use raised nursery beds (15cm height) to ensure proper water drainage.",
            "• Sterilize the nursery soil using heat (Solarization) or bio-pesticides before sowing.",
            "• Avoid over-watering and overcrowding of chilli seedlings in the nursery area."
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
            if(!isImageLoaded) return alert("Upload a chilli leaf image!");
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
            PageMethods.SaveAnalysis("chilli", currentFileName, disease.name, disease.risk);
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