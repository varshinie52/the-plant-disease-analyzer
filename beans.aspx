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
    <title>PlantCare  | Beans Analyzer</title>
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
        .success-box { text-align: center; padding: 50px; border: 2px solid var(--vibrant-green); border-radius: 20px; background: rgba(37, 249, 0, 0.05); animation: glowPulse 2s infinite ease-in-out; }
        @keyframes glowPulse { 0% { box-shadow: 0 0 15px rgba(37, 249, 0, 0.2); border-color: var(--vibrant-green); } 50% { box-shadow: 0 0 30px rgba(37, 249, 0, 0.5); border-color: #fff; } 100% { box-shadow: 0 0 15px rgba(37, 249, 0, 0.2); border-color: var(--vibrant-green); } }
        .success-checkmark { font-size: 80px; color: var(--vibrant-green); display: block; margin-bottom: 20px; }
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
                    <p style="font-size: 11px; letter-spacing: 3px; color: var(--text-muted);">BEANS ANALYZER UNIT</p>
                </div>
                <div class="upload-area" onclick="document.getElementById('fileInput').click()">
                    <div id="upTxt">📸<br>UPLOAD LEAF IMAGE</div>
                    <input type="file" id="fileInput" hidden onchange="previewImg(this)">
                    <img id="preview">
                </div>
                <button type="button" class="btn-scan" onclick="runAnalysis()">Analyze Specimen</button>
            </div>
            <div class="result-panel">
                <div id="idleText" style="text-align: center; margin-top: 150px; opacity: 0.2;">
                    <h1 style="font-size: 60px; letter-spacing: 15px;">SYSTEM IDLE</h1>
                    <p>Awaiting high-resolution leaf input for neural analysis.</p>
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
                <div class="modal-cart-icon">🛒 <span id="cartCountLabel" class="cart-badge">0</span></div>
                <span style="position: absolute; right: 25px; top: 20px; cursor: pointer; font-size: 24px;" onclick="closeModal('medModal')">✕</span>
                <div style="background: #151515; height: 400px; border-radius: 20px; display: flex; align-items: center; justify-content: center; border: 1px solid var(--border); overflow: hidden;">
                    <img id="modalMedImage" src="" style="width: 100%; height: 100%; object-fit: contain; display: block;">
                </div>
                <div>
                    <h1 id="modalMedName">--</h1>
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
                        <option value="UPI / Online Payment">UPI / Online Payment</option>
                        <option value="Credit/Debit Card">Credit/Debit Card</option>
                        <option value="Cash on Delivery">Cash on Delivery</option>
                    </select>
                    <input type="text" id="payDetail" placeholder="Payment Details" style="display: none;">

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
            <div class="tip"><strong>🌱 Healthy Soil</strong>Rich nutrients support strong growth and immunity.</div>
            <div class="tip"><strong>💧 Proper Watering</strong>Avoid overwatering to prevent fungal root damage.</div>
            <div class="tip ="><strong>🔍 Regular Monitoring</strong>Check leaves frequently to detect symptoms early.</div>
        </div>
    </form>

    <script>
        let isImageLoaded = false; let currentFileName = ""; let avgColor = {r:0, g:0, b:0}; let cart = []; let bestMatch = null;

     const DISEASE_DB = [
    { 
        name: "Bean Rust", 
        risk: "High", 
        color: {r:120, g:70, b:40}, // பழுப்பு நிற துருப் புள்ளிகள்
        med: "Tebuconazole", 
        price: "₹ 550", 
        image: "images/tz.jpg",
        desc: "A fungal disease causing cinnamon-brown pustules on the undersides of leaves, leading to leaf drop and reduced pod quality.",
        usage: "Foliar spray: Apply evenly on infected leaves during early morning or evening for maximum absorption.", 
        dosage: "Mix 1ml per Litre of water. Repeat the spray every 10 days if symptoms persist.", 
        crops: "Beans, Peas, Soybean", 
        safety: "Avoid spraying during strong sunlight. Wear a protective mask during application.",
        remedies: [
            "1• Remove and burn infected leaves immediately to prevent the rapid spread of fungal spores.",
            "2• Space plants properly to allow maximum airflow and reduce moisture levels in the canopy.",
            "3• Avoid overhead irrigation to keep the foliage as dry as possible during humid weather."
        ] 
    },
    { 
        name: "Bean Anthracnose", 
        risk: "Critical", 
        color: {r:60, g:45, b:35}, // கரும் பழுப்பு நிற காயங்கள்
        med: "Carbendazim", 
        price: "₹ 380", 
        image: "images/carr.jpg",
        desc: "Causes dark, sunken lesions on pods and leaf veins, common in cool and wet weather conditions.",
        usage: "Protective spray: Focus on all green parts of the plant, especially the developing bean pods.", 
        dosage: "Mix 2g per Litre of water. Repeat the spray if wet weather persists.", 
        crops: "Green Beans, Lima Beans", 
        safety: "Highly toxic to fish. Do not spray near open water sources or ponds.",
        remedies: [
            "• Use only certified disease-free seeds to ensure a healthy start for every planting cycle.",
            "• Avoid working in or walking through the bean fields when the plants are wet with dew or rain.",
            "• Practice a 3-year crop rotation with corn or grains to break the soil-borne pathogen cycle."
        ] 
    },
    { 
        name: "Common Bacterial Blight", 
        risk: "High", 
        color: {r:140, g:130, b:60}, // மஞ்சள் விளிம்புடன் கூடிய பழுப்பு புள்ளிகள்
        med: "Copper Hydroxide", 
        price: "₹ 460", 
        image: "images/ch.webp",
        desc: "Bacterial pathogen creating large, water-soaked spots with yellow borders that eventually turn brown and brittle.",
        usage: "Protective spray: Cover both sides of the leaves thoroughly at the first sign of leaf spots.", 
        dosage: "Mix 3g per Litre of water. Apply at 7 to 10 day intervals.", 
        crops: "Beans, Pepper, Cowpea", 
        safety: "Can cause severe eye irritation. Wear protective goggles and gloves during mixing.",
        remedies: [
            "• Eradicate weed hosts near the bean field that may harbor the harmful bacteria.",
            "• Avoid touching or harvesting beans while dew is present on the foliage to stop mechanical spread.",
            "• Deep plough the soil after harvest to bury and decompose any infected plant residues."
        ] 
    },
    { 
        name: "Powdery Mildew", 
        risk: "Moderate", 
        color: {r:190, g:190, b:190}, // வெண்மையான மாவு போன்ற பூச்சு
        med: "Wettable Sulfur", 
        price: "₹ 240", 
        image: "images/wss.jpg",
        desc: "A white powdery fungal growth on leaves and stems, leading to yellowing, stunting, and reduced harvest.",
        usage: "Coverage spray: Apply as a wet spray during the cool hours of the day for better adherence.", 
        dosage: "Mix 3g per Litre of water. Ensure thorough coverage of the entire plant surface.", 
        crops: "Beans, Peas, Grapes", 
        safety: "Do not apply when temperatures exceed 30°C to avoid potential leaf burn.",
        remedies: [
            "• Prune overlapping foliage to increase sunlight penetration and reduce humidity in the center.",
            "• Use resistant bean cultivars whenever possible to minimize the need for chemical applications.",
            "• Keep the field area completely free of powdery mildew host weeds like wild legumes."
        ] 
    },
    { 
        name: "Bean Mosaic Virus", 
        risk: "Moderate", 
        color: {r:110, g:140, b:80}, // பச்சை மற்றும் மஞ்சள் கலந்த இலைகள்
        med: "Neem Oil Solution", 
        price: "₹ 310", 
        image: "images/no.webp",
        desc: "Spread by aphids, causing mottled green patterns and leaf curling, which leads to distorted pods.",
        usage: "Anti-feedant spray: Spray under the leaves to repel and control aphid populations.", 
        dosage: "Mix 5ml per Litre with mild soap solution. Repeat the application every 5 days.", 
        crops: "Beans, Cowpea, Mung Bean", 
        safety: "Natural product. Keep out of reach of children and store in a cool, dark place.",
        remedies: [
            "• Monitor for aphids constantly and treat with insecticidal soap at the first sign of infestation.",
            "• Immediately remove and destroy any plant showing mosaic patterns to prevent further spread.",
            "• Maintain a weed-free buffer zone around the bean field to reduce insect hiding spots."
        ] 
    },
    { 
        name: "Halo Blight", 
        risk: "Critical", 
        color: {r:150, g:160, b:100}, // வெளிறிய மஞ்சள் நிற வளையங்கள்
        med: "Streptocycline", 
        price: "₹ 160", 
        image: "images/strptocycline.jpg",
        desc: "Bacterial infection causing small spots with broad, pale yellowish halos around them, thrive in cool weather.",
        usage: "Bacterial drench: Target the foliage and the soil surface near the plant base.", 
        dosage: "Mix 1g in 10 Litres of water. Use for soil drenching and preventive spraying.", 
        crops: "Beans, Cabbage, Cauliflower", 
        safety: "Use agricultural-grade antibiotics only as directed. Wear a face mask during mixing.",
        remedies: [
            "• Avoid using farm-saved seeds from previously infected bean crops for the next season.",
            "• Sterilize all farming equipment with disinfectant before moving between different plots.",
            "• Ensure excellent soil drainage to prevent the spread of bacteria through standing water."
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
            if(!isImageLoaded) return alert("Upload a leaf image!");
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
            PageMethods.SaveAnalysis("Beans", currentFileName, disease.name, disease.risk);
        }

        function openMedModal() {
            document.getElementById('medModal').style.display = 'flex';
            document.getElementById('modalMedImage').src = bestMatch.image; 
            document.getElementById('modalMedName').innerText = bestMatch.med;
            document.getElementById('modalPrice').innerText = bestMatch.price;
            document.getElementById('modalDesc').innerText = bestMatch.desc;
            
            // --- விவரங்கள் தெரிவதற்காக சேர்க்கப்பட்ட வரிகள் ---
            document.getElementById('modalUsage').innerText = bestMatch.usage;
            document.getElementById('modalDosage').innerText = bestMatch.dosage;
            document.getElementById('modalCrops').innerText = bestMatch.crops;
            document.getElementById('modalSafety').innerText = bestMatch.safety;
        }

        function addToCart() { cart.push(bestMatch.med); document.getElementById('cartCountLabel').innerText = cart.length; alert(bestMatch.med + " added to cart!"); }

        function togglePayInput() {
            const method = document.getElementById('payMethod').value;
            const detailInput = document.getElementById('payDetail');
            if (method && method !== 'Cash on Delivery') {
                detailInput.style.display = 'block';
                detailInput.placeholder = method.includes('UPI') ? "Enter UPI ID" : "Enter Card Details";
            } else { detailInput.style.display = 'none'; }
        }

        function placeOrder() {
            const medName = document.getElementById('orderMed').value;
            const price = document.getElementById('orderPrice').value;
            const name = document.getElementById('custName').value;
            const phone = document.getElementById('custPhone').value;
            const addr = document.getElementById('custAddr').value;
            const method = document.getElementById('payMethod').value;
            const payDetail = document.getElementById('payDetail');

            if(!name || !phone || !addr || !method) return alert("Please fill all details!");
            if(method !== 'Cash on Delivery' && !payDetail.value) {
                return alert("Please enter payment info to continue!");
            }

            PageMethods.PlaceOrder(medName, price, name, phone, addr, method, 
                function(response) {
                    if(response === "Success") {
                        document.getElementById('orderModal').style.display = 'none';
                        document.getElementById('successModal').style.display = 'flex';
                    } else { alert(response); }
                }
            );
        }

        function openOrderPage() { closeModal('medModal'); document.getElementById('orderModal').style.display = 'flex'; document.getElementById('orderMed').value = bestMatch.med; document.getElementById('orderPrice').value = bestMatch.price; }
        function closeModal(id) { document.getElementById(id).style.display = 'none'; }
        function goToProducts() {
    window.location.href = "paymed.aspx"; // இங்கு உங்கள் தயாரிப்பு பக்கத்தின் பெயரை கொடுக்கவும்
}
    </script>
</body>
</html>