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
    <title>PlantCare |Brinjal Analyzer</title>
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
                    <p style="font-size: 11px; letter-spacing: 3px; color: var(--text-muted);">BRINJAL ANALYZER UNIT</p>
                </div>

                <div class="upload-area" onclick="document.getElementById('fileInput').click()">
                    <div id="upTxt">📸<br>UPLOAD BRINJAL LEAF</div>
                    <input type="file" id="fileInput" hidden onchange="previewImg(this)">
                    <img id="preview">
                </div>
                <button type="button" class="btn-scan" onclick="runAnalysis()">Analyze Specimen</button>
            </div>

            <div class="result-panel">
                <div id="idleText" style="text-align: center; margin-top: 150px; opacity: 0.2;">
                    <h1 style="font-size: 60px; letter-spacing: 15px;">SYSTEM IDLE</h1>
                    <p>Awaiting high-resolution leaf input for brinjal neural analysis.</p>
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
        name: "Phomopsis Blight", 
        risk: "Critical", 
        color: {r:65, g:55, b:45}, // இலை மற்றும் பழங்களில் பழுப்பு நிற வட்டப்புள்ளிகள்
        med: "Carbendazim", 
        price: "₹ 520", 
        image: "images/carr.jpg",
        desc: "A severe fungal disease that causes circular brown spots on leaves and soft rot on the fruits, leading to heavy yield loss.",
        usage: "Foliar spray: Apply evenly to all green parts of the plant, especially the developing fruits.", 
        dosage: "Mix 2g per Litre of water. Apply at 10-day intervals during the fruiting stage.", 
        crops: "Brinjal, Tomato", 
        safety: "Toxic to aquatic life. Store in a cool dry place away from children.",
        remedies: [
            "• Remove and burn all infected leaves and rotten fruits immediately to stop the spread.",
            "• Use only certified disease-free seeds for planting your next crop cycle.",
            "• Rotate with cereals or legumes to prevent the buildup of fungal spores in the soil."
        ] 
    },
    { 
        name: "Little Leaf Disease", 
        risk: "Critical", 
        color: {r:140, g:160, b:70}, // சிறிய மற்றும் வெளிர் பச்சை நிற இலைகள்
        med: "Tetracycline", 
        price: "₹ 210", 
        image: "images/te.webp",
        desc: "Caused by Phytoplasma and spread by leafhoppers, resulting in tiny, stunted leaves and no fruit formation.",
        usage: "Root zone drenching: Focus on the base of the infected plant to target the systemic infection.", 
        dosage: "Mix 1g per 5 Litres of water. Treat surrounding healthy plants as a preventive measure.", 
        crops: "Brinjal, Pepper", 
        safety: "Wear gloves during application. Wash hands thoroughly after handling the antibiotic.",
        remedies: [
            "• Control the leafhopper population using light traps or recommended insecticides.",
            "• Immediately uproot and destroy plants showing stunting or tiny leaf symptoms.",
            "• Eradicate weed hosts like Solanum nigrum near the field which harbor the pathogen."
        ] 
    },
    { 
        name: "Bacterial Wilt", 
        risk: "Critical", 
        color: {r:160, g:170, b:130}, // செடி திடீரென வாடுதல் (Pale/Yellowish Wilt)
        med: "Streptocycline", 
        price: "₹ 150", 
        image: "images/strptocycline.jpg",
        desc: "Soil-borne bacteria that block water flow, leading to sudden wilting and collapse of the entire plant.",
        usage: "Drenching: Apply directly to the soil around the root zone of infected and nearby plants.", 
        dosage: "Mix 1g per 10 Litres of water. Apply at the first sign of wilting in the field.", 
        crops: "Brinjal, Ginger, Potato", 
        safety: "Always wear a face mask when mixing antibiotic powders to avoid inhalation.",
        remedies: [
            "• Solarize the soil during peak summer before transplanting to kill bacterial colonies.",
            "• Avoid planting in fields with poor drainage or a history of waterlogging issues.",
            "• Use resistant cultivars like 'Swarna' or 'Pusa Hybrid-6' for areas prone to wilt."
        ] 
    },
    { 
        name: "Cercospora Leaf Spot", 
        risk: "Moderate", 
        color: {r:90, g:85, b:60}, // சாம்பல் நிற மையத்துடன் கூடிய புள்ளிகள்
        med: "Chlorothalonil", 
        price: "₹ 440", 
        image: "images/c.jpg",
        desc: "Causes small, angular spots with gray centers on the leaves, leading to yellowing and premature leaf drop.",
        usage: "Protective spray: Wet the foliage thoroughly when spots first appear on the lower leaves.", 
        dosage: "Mix 2ml per Litre of water. Repeat the application every 7 to 10 days.", 
        crops: "Brinjal, Beans", 
        safety: "Avoid contact with eyes. Wear protective eyewear and long-sleeved clothing.",
        remedies: [
            "• Ensure adequate plant spacing to allow sunlight and air into the plant canopy.",
            "• Avoid watering in the late evening to prevent prolonged leaf wetness overnight.",
            "• Thoroughly clean up and destroy all crop residues after the final harvest."
        ] 
    },
    { 
        name: "Powdery Mildew", 
        risk: "Moderate", 
        color: {r:190, g:190, b:190}, // இலைகளின் பின்னால் வெள்ளை மாவு பூச்சு
        med: "Wettable Sulfur", 
        price: "₹ 240", 
        image: "images/wss.jpg",
        desc: "Fungal infection appearing as a white powdery coating on the undersides of leaves, affecting growth.",
        usage: "Wettable powder spray: Apply a thorough coating at the first sign of white dust.", 
        dosage: "Mix 3g per Litre of water. Best applied during the cooler parts of the day.", 
        crops: "Brinjal, Cucumber", 
        safety: "Do not apply in temperatures above 30°C to avoid causing sulfur-induced leaf burn.",
        remedies: [
            "• Increase sunlight exposure by pruning overlapping branches and dense foliage.",
            "• Use organic sulfur spray at 15-day intervals as a preventive measure.",
            "• Keep the field and boundaries free of weeds that act as powdery mildew hosts."
        ] 
    },
    { 
        name: "Fusarium Wilt", 
        risk: "High", 
        color: {r:130, g:110, b:60}, // இலைகள் மஞ்சள் நிறமாகி வாடுதல்
        med: "Trichoderma Viride", 
        price: "₹ 290", 
        image: "images/tv.jpg",
        desc: "Soil-borne fungus causing yellowing and wilting of the lower leaves first, eventually killing the plant.",
        usage: "Bio-control drench: Mix with organic manure or water for root zone protection.", 
        dosage: "Mix 5g per Litre of water. Drench the base of the plant during transplanting.", 
        crops: "Brinjal, Banana, Tomato", 
        safety: "Safe bio-product. Store in shade to maintain the viability of beneficial microbes.",
        remedies: [
            "• Apply organic manures like Neem cake to the soil to suppress fungal growth.",
            "• Avoid water stress during fruit development to maintain plant immunity.",
            "• Practice a 3-year crop rotation with non-solanaceous plants like paddy or corn."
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
            if(!isImageLoaded) return alert("Upload a brinjal leaf image!");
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
            PageMethods.SaveAnalysis("brinjal", currentFileName, disease.name, disease.risk);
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