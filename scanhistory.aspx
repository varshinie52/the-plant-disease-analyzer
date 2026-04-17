 <%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Scan History | Plant Analyzer</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@700&family=Inter:wght@400;600&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --bg-color: #030303;
            --neon-green: #39FF14;
            --panel-bg: rgba(15, 15, 15, 0.98);
            --grid-color: rgba(57, 255, 20, 0.05);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { 
            background-color: var(--bg-color); 
            color: white; font-family: 'Inter', sans-serif; padding: 30px; 
            background-image: linear-gradient(var(--grid-color) 1px, transparent 1px), linear-gradient(90deg, var(--grid-color) 1px, transparent 1px);
            background-size: 40px 40px;
        }

        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; border-bottom: 1px solid #222; padding-bottom: 15px; }
        .header h1 { font-family: 'Orbitron'; color: var(--neon-green); letter-spacing: 5px; text-shadow: 0 0 10px rgba(57,255,20,0.5); }

        /* Search Section */
        .search-container { margin-bottom: 20px; display: flex; gap: 10px; }
        .search-input { 
            background: #111; border: 1px solid #333; color: white; padding: 10px 15px; 
            border-radius: 5px; width: 300px; font-family: 'Inter';
        }
        .btn-search { 
            background: var(--neon-green); color: black; border: none; padding: 10px 20px; 
            border-radius: 5px; font-weight: bold; cursor: pointer; font-family: 'Orbitron';
        }

        /* History Panel */
        .history-panel { background: var(--panel-bg); border: 1px solid #222; border-radius: 15px; padding: 25px; box-shadow: 0 10px 40px rgba(0,0,0,0.8); }
        .history-panel h3 { color: var(--neon-green); font-family: 'Orbitron'; font-size: 0.9rem; margin-bottom: 20px; display: flex; align-items: center; gap: 10px; }
        
        table { width: 100%; border-collapse: collapse; }
        th { text-align: left; color: #555; font-size: 0.75rem; text-transform: uppercase; padding: 15px; border-bottom: 2px solid #222; }
        td { padding: 18px 15px; border-bottom: 1px solid #111; font-size: 0.85rem; color: #ddd; vertical-align: top; }
        tr:hover { background: rgba(57, 255, 20, 0.03); }

        .crop-name { color: white; font-weight: bold; text-transform: uppercase; }
        .disease-tag { color: var(--neon-green); background: rgba(57, 255, 20, 0.1); padding: 4px 10px; border-radius: 4px; font-size: 0.75rem; border: 1px solid var(--neon-green); }
        .symptoms-box { color: #888; font-style: italic; max-width: 300px; line-height: 1.4; }
        .date-txt { color: #555; font-family: monospace; }
        
        .hub-btn { text-decoration: none; color: var(--neon-green); border: 1px solid var(--neon-green); padding: 8px 20px; border-radius: 5px; font-size: 0.8rem; }
    </style>
</head>
<body>

    <script runat="server">
        string connString = @"Data Source=.\SQLEXPRESS;Initial Catalog=PlantDB;Integrated Security=True;";
        
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) {
                LoadHistory(); // Calls the empty version
            }
        }

        // Method 1: No Search Term (Fixed for VS 2008)
        private void LoadHistory() {
            LoadHistoryWithSearch("");
        }

        // Method 2: With Search Term
        private void LoadHistoryWithSearch(string searchTerm) {
            using (SqlConnection conn = new SqlConnection(connString)) {
                try {
                    conn.Open();
                    string query = "SELECT CropName, DiseaseName, Symptoms, ScanDate FROM ScanHistory";
                    
                    if (!string.IsNullOrEmpty(searchTerm)) {
                        query += " WHERE CropName LIKE @search OR DiseaseName LIKE @search";
                    }
                    query += " ORDER BY ScanDate DESC";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    if (!string.IsNullOrEmpty(searchTerm)) {
                        cmd.Parameters.AddWithValue("@search", "%" + searchTerm + "%");
                    }

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    
                    rptHistory.DataSource = dt;
                    rptHistory.DataBind();
                } catch (Exception ex) {
                    // Logic to show error if needed
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e) {
            LoadHistoryWithSearch(txtSearch.Text);
        }
    </script>

    <form id="form1" runat="server">
        <div class="header">
            <h1>SCAN RECORDS</h1>
            <a href="adboard.aspx" class="hub-btn">BACK TO HUB</a>
        </div>

        <div class="search-container">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input" placeholder="Search Crop or Disease..."></asp:TextBox>
            <asp:Button ID="btnSearch" runat="server" Text="FILTER" CssClass="btn-search" OnClick="btnSearch_Click" />
        </div>

        <div class="history-panel">
            <h3><i class="fas fa-microscope"></i> ANALYSIS ARCHIVE</h3>
            <table>
                <thead>
                    <tr>
                        <th>Scan Date</th>
                        <th>Host Specimen</th>
                        <th>Pathogen Identified</th>
                        <th>Clinical Symptoms</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptHistory" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td class="date-txt"><%# Eval("ScanDate", "{0:yyyy.MM.dd | HH:mm}") %></td>
                                <td class="crop-name"><%# Eval("CropName") %></td>
                                <td><span class="disease-tag"><%# Eval("DiseaseName") %></span></td>
                                <td class="symptoms-box"><%# Eval("Symptoms") %></td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
    </form>
</body>
</html>