  <%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="UTF-8">
    <title>Systems Overview | Plant Analyzer</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@700&family=Inter:wght@400;600&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --bg-color: #030303;
            --neon-green: #39FF14;
            --panel-bg: rgba(15, 15, 15, 0.95);
            --grid-color: rgba(57, 255, 20, 0.05);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { 
            background-color: var(--bg-color); 
            color: white; font-family: 'Inter', sans-serif; padding: 30px; 
            background-image: linear-gradient(var(--grid-color) 1px, transparent 1px), linear-gradient(90deg, var(--grid-color) 1px, transparent 1px);
            background-size: 40px 40px;
        }

        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; }
        .header h1 { font-family: 'Orbitron'; color: var(--neon-green); letter-spacing: 5px; text-shadow: 0 0 10px rgba(57,255,20,0.5); }

        /* --- STATS CARDS --- */
        .stats-row { display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; margin-bottom: 30px; }
        .stat-card {
            background: var(--panel-bg);
            border: 1px solid #222;
            padding: 20px;
            border-radius: 12px;
            text-align: center;
            border-bottom: 3px solid var(--neon-green);
        }
        .stat-card span { font-size: 0.7rem; color: #888; text-transform: uppercase; letter-spacing: 1px; }
        .stat-card b { display: block; font-size: 1.8rem; font-family: 'Orbitron'; color: var(--neon-green); margin-top: 5px; }

        /* --- DATA MAP GRAPH --- */
        .graph-container {
            background: rgba(10, 10, 10, 0.95);
            border: 1px solid #222;
            border-radius: 20px;
            height: 350px;
            position: relative;
            padding: 40px 20px;
            margin-bottom: 30px;
            box-shadow: inset 0 0 50px rgba(57, 255, 20, 0.05);
        }
        .svg-layer { width: 100%; height: 100%; overflow: visible; }
        .data-line { fill: none; stroke: var(--neon-green); stroke-width: 3; opacity: 0.8; filter: drop-shadow(0 0 8px var(--neon-green)); }
        .point-dot { fill: #fff; stroke: var(--neon-green); stroke-width: 2; r: 5; animation: pulse-glow 2s infinite; }
        @keyframes pulse-glow { 0% { filter: drop-shadow(0 0 2px var(--neon-green)); r: 5; } 50% { filter: drop-shadow(0 0 15px var(--neon-green)); r: 7; } 100% { filter: drop-shadow(0 0 2px var(--neon-green)); r: 5; } }
        .point-label { font-family: 'Orbitron'; font-size: 10px; fill: var(--neon-green); font-weight: bold; }

        /* --- PANELS GRID --- */
        .panel-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 30px; }
        .full-panel { grid-column: span 2; }
        .data-panel { background: var(--panel-bg); border: 1px solid #222; border-radius: 15px; padding: 25px; }
        .data-panel h3 { color: var(--neon-green); font-family: 'Orbitron'; font-size: 0.9rem; margin-bottom: 20px; text-transform: uppercase; }
        
        table { width: 100%; border-collapse: collapse; }
        th { text-align: left; color: #555; font-size: 0.7rem; text-transform: uppercase; padding: 12px; border-bottom: 1px solid #222; }
        td { padding: 12px; border-bottom: 1px solid #111; font-size: 0.85rem; color: #bbb; }
        
        .price-txt { color: var(--neon-green); font-weight: bold; }
        .status-pill { color: #39FF14; background: rgba(57, 255, 20, 0.1); padding: 3px 8px; border-radius: 4px; font-size: 0.7rem; font-weight: 600; border: 1px solid rgba(57, 255, 20, 0.2); }
        .hub-btn { text-decoration: none; color: var(--neon-green); border: 1px solid var(--neon-green); padding: 6px 15px; border-radius: 5px; font-size: 0.8rem; transition: 0.3s; }
        .hub-btn:hover { background: var(--neon-green); color: black; }
    </style>
</head>
<body>

    <script runat="server">
        string connString = @"Data Source=.\SQLEXPRESS;Initial Catalog=PlantDB;Integrated Security=True;";
        
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) {
                LoadDashboard();
            }
        }

        private void LoadDashboard() {
            using (SqlConnection conn = new SqlConnection(connString)) {
                try {
                    conn.Open();
                    
                    // 1. Stats Counter
                    lblTotalUsers.Text = new SqlCommand("SELECT COUNT(*) FROM Users", conn).ExecuteScalar().ToString();
                    lblTotalMeds.Text = new SqlCommand("SELECT COUNT(*) FROM PlantMedicines", conn).ExecuteScalar().ToString();
                    
                    // 2. Load User Registry
                    SqlDataAdapter daUsers = new SqlDataAdapter("SELECT TOP 10 Username, Role, Email, Phone FROM Users ORDER BY Username ASC", conn);
                    DataTable dtUsers = new DataTable();
                    daUsers.Fill(dtUsers);
                    rptUsers.DataSource = dtUsers;
                    rptUsers.DataBind();

                    // 3. Load Recent Activity
                    SqlDataAdapter daHistory = new SqlDataAdapter("SELECT TOP 10 ScanDate, CropName, DiseaseName FROM ScanHistory ORDER BY ScanDate DESC", conn);
                    DataTable dtHistory = new DataTable();
                    daHistory.Fill(dtHistory);

                    if (dtHistory.Rows.Count > 0) {
                        rptRecentActivity.DataSource = dtHistory;
                        rptRecentActivity.DataBind();
                        phNoData.Visible = false;
                        phHistoryTable.Visible = true;
                    } else {
                        phNoData.Visible = true;
                        phHistoryTable.Visible = false;
                    }

                    // 4. Load Plant Medicines Inventory
                    SqlDataAdapter daMeds = new SqlDataAdapter("SELECT MedicineName, Category, Price, SuitableCrops FROM PlantMedicines ORDER BY Category, MedicineName", conn);
                    DataTable dtMeds = new DataTable();
                    daMeds.Fill(dtMeds);
                    rptMedicines.DataSource = dtMeds;
                    rptMedicines.DataBind();

                } catch (Exception ex) {
                    // Log error
                }
            }
        }
    </script>

    <form id="form1" runat="server">
        <div class="header">
            <h1>ANALYTICS ENGINE</h1>
            <a href="adboard.aspx" class="hub-btn">HUB ACCESS</a>
        </div>

        <div class="stats-row">
            <div class="stat-card">
                <span>Analysts Count</span>
                <b><asp:Label ID="lblTotalUsers" runat="server" Text="0"></asp:Label></b>
            </div>
            <div class="stat-card">
                <span>Total Medicines</span>
                <b><asp:Label ID="lblTotalMeds" runat="server" Text="0"></asp:Label></b>
            </div>
            <div class="stat-card">
                <span>Identified Pathogens</span>
                <b>72</b>
            </div>
        </div>

        <div class="data-panel full-panel" style="margin-bottom: 30px;">
            <h3><i class="fas fa-pills"></i> Plant Medicines Inventory</h3>
            <div style="max-height: 400px; overflow-y: auto;">
                <table>
                    <thead>
                        <tr>
                            <th>Medicine Name</th>
                            <th>Category</th>
                            <th>Price</th>
                            <th>Target Crops</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptMedicines" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td><strong style="color:white;"><%# Eval("MedicineName") %></strong></td>
                                    <td><span class="status-pill"><%# Eval("Category") %></span></td>
                                    <td class="price-txt">₹<%# Eval("Price") %></td>
                                    <td style="font-size: 0.8rem;"><%# Eval("SuitableCrops") %></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="panel-grid">
            <div class="data-panel">
                <h3><i class="fas fa-users-cog"></i> USER REGISTRY</h3>
                <table>
                    <thead>
                        <tr>
                            <th>Username</th>
                            <th>Role</th>
                            <th>Phone</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptUsers" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td><strong style="color:white;"><%# Eval("Username") %></strong></td>
                                    <td><span class="status-pill" style="color: #00d2ff; border-color: rgba(0, 210, 255, 0.3);"><%# Eval("Role") %></span></td>
                                    <td class="phone-txt"><%# Eval("Phone") %></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>

            <div class="data-panel">
                <h3><i class="fas fa-history"></i> RECENT SCAN ACTIVITY</h3>
                <asp:PlaceHolder ID="phNoData" runat="server" Visible="false">
                    <p style="text-align:center; padding:20px; color:#555;">NO ACTIVITY DETECTED</p>
                </asp:PlaceHolder>
                
                <asp:PlaceHolder ID="phHistoryTable" runat="server">
                    <table>
                        <thead>
                            <tr>
                                <th>Timestamp</th>
                                <th>Crop</th>
                                <th>Disease</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptRecentActivity" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td style="font-size: 0.75rem; color: #888;"><%# Eval("ScanDate", "{0:MM.dd HH:mm}") %></td>
                                        <td style="color:white; font-weight: bold;"><%# Eval("CropName") %></td>
                                        <td><span class="status-pill"><%# Eval("DiseaseName") %></span></td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </asp:PlaceHolder>
            </div>
        </div>
    </form>
</body>
</html>