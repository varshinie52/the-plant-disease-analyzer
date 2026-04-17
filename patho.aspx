 <%@ Page Language="C#" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<script runat="server">
    // Connection string check panniko
    string connStr = @"Data Source=.\SQLEXPRESS;Initial Catalog=PlantDB;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) 
        { 
            BindDropdown(); // Crops-a load panna
            BindDiseases(); // Table-la data-va kaatta
        }
    }

    void BindDropdown()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            SqlCommand cmd = new SqlCommand("SELECT CropID, CropName FROM Specimens ORDER BY CropName", con);
            con.Open();
            ddlCrops.DataSource = cmd.ExecuteReader();
            ddlCrops.DataTextField = "CropName";
            ddlCrops.DataValueField = "CropID";
            ddlCrops.DataBind();
            ddlCrops.Items.Insert(0, new ListItem("-- Select Crop --", "0"));
        }
    }

    void BindDiseases()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            // MUKKIYAM: Intha JOIN query thaan ID-a name-ah mathum
            string query = @"SELECT D.DiseaseID, S.CropName, D.DiseaseName, D.Symptoms, D.Remedies 
                             FROM DiseaseInfo D 
                             INNER JOIN Specimens S ON D.CropID = S.CropID 
                             ORDER BY D.DiseaseID DESC";
            
            SqlDataAdapter sda = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            sda.Fill(dt);
            rptDiseases.DataSource = dt;
            rptDiseases.DataBind();
        }
    }

    protected void btnAdd_Click(object sender, EventArgs e)
    {
        if (ddlCrops.SelectedValue != "0" && !string.IsNullOrEmpty(txtDiseaseName.Text))
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "INSERT INTO DiseaseInfo (CropID, DiseaseName, Symptoms, Remedies) VALUES (@cid, @name, @sym, @rem)";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@cid", ddlCrops.SelectedValue);
                cmd.Parameters.AddWithValue("@name", txtDiseaseName.Text.Trim());
                cmd.Parameters.AddWithValue("@sym", txtSymptoms.Text.Trim());
                cmd.Parameters.AddWithValue("@rem", txtRemedies.Text.Trim());
                con.Open();
                cmd.ExecuteNonQuery();
            }
            // Reset inputs
            txtDiseaseName.Text = ""; txtSymptoms.Text = ""; txtRemedies.Text = "";
            ddlCrops.SelectedValue = "0";
            BindDiseases();
        }
    }

    protected void rptDiseases_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Delete")
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM DiseaseInfo WHERE DiseaseID = @id", con);
                cmd.Parameters.AddWithValue("@id", e.CommandArgument);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            BindDiseases();
        }
    }
</script>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Pathology Hub | Plant Analyzer</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root { --bg: #030303; --card: #0f0f0f; --neon: #39FF14; --red: #ff3131; --gray: #888; }
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Inter', sans-serif; }
        body { background-color: var(--bg); color: #fff; padding: 40px; }
        
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 40px; border-bottom: 1px solid #111; padding-bottom: 20px; }
        .header h1 { letter-spacing: 4px; font-weight: 900; }

        .form-container { background: var(--card); border: 1px dashed var(--neon); padding: 30px; border-radius: 15px; margin-bottom: 50px; }
        .grid-inputs { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 20px; }
        .input-group { display: flex; flex-direction: column; gap: 10px; }
        .input-group label { font-size: 0.8rem; color: var(--neon); font-weight: bold; text-transform: uppercase; }
        
        .txt-input, .ddl-input { background: #111; border: 1px solid #333; padding: 12px; color: #fff; border-radius: 5px; outline: none; }
        .txt-input:focus { border-color: var(--neon); }
        textarea.txt-input { height: 80px; resize: none; }

        .btn-add { background: var(--neon); color: #000; border: none; padding: 15px; border-radius: 5px; font-weight: bold; cursor: pointer; width: 100%; transition: 0.3s; }
        .btn-add:hover { box-shadow: 0 0 20px var(--neon); }

        .data-table { width: 100%; border-collapse: collapse; background: var(--card); border-radius: 15px; overflow: hidden; margin-top: 20px; }
        .data-table th { background: #111; padding: 15px; text-align: left; color: var(--neon); font-size: 0.8rem; text-transform: uppercase; }
        .data-table td { padding: 15px; border-bottom: 1px solid #1a1a1a; font-size: 0.9rem; }
        
        .crop-badge { background: rgba(57, 255, 20, 0.1); color: var(--neon); padding: 4px 10px; border-radius: 4px; font-size: 0.75rem; font-weight: bold; }
        .btn-delete { color: var(--red); background: none; border: none; cursor: pointer; font-size: 1.1rem; }
        
        .back-link { color: var(--neon); text-decoration: none; font-size: 0.8rem; border: 1px solid var(--neon); padding: 10px 20px; border-radius: 5px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <h1>🛡️ PATHOLOGY HUB</h1>
            <a href="ControlCenter.aspx" class="back-link"><i class="fas fa-arrow-left"></i> BACK</a>
        </div>

        <div class="form-container">
            <div class="grid-inputs">
                <div class="input-group">
                    <label>Select Crop</label>
                    <asp:DropDownList ID="ddlCrops" runat="server" CssClass="ddl-input"></asp:DropDownList>
                </div>
                <div class="input-group">
                    <label>Disease Name</label>
                    <asp:TextBox ID="txtDiseaseName" runat="server" CssClass="txt-input" placeholder="Enter disease name"></asp:TextBox>
                </div>
            </div>
            <div class="grid-inputs">
                <div class="input-group">
                    <label>Symptoms</label>
                    <asp:TextBox ID="txtSymptoms" runat="server" TextMode="MultiLine" CssClass="txt-input" placeholder="Describe symptoms"></asp:TextBox>
                </div>
                <div class="input-group">
                    <label>Remedies / Solutions</label>
                    <asp:TextBox ID="txtRemedies" runat="server" TextMode="MultiLine" CssClass="txt-input" placeholder="Organic/Chemical solutions"></asp:TextBox>
                </div>
            </div>
            <asp:Button ID="btnAdd" runat="server" Text="REGISTER DISEASE DATA" CssClass="btn-add" OnClick="btnAdd_Click" />
        </div>

        <h2 style="color:var(--gray); font-size:0.9rem; letter-spacing:2px; margin-bottom:15px;">REGISTERED RECORDS</h2>
        <table class="data-table">
            <thead>
                <tr>
                    <th>Crop Name</th>
                    <th>Disease</th>
                    <th>Symptoms</th>
                    <th>Remedies</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptDiseases" runat="server" OnItemCommand="rptDiseases_ItemCommand">
                    <ItemTemplate>
                        <tr>
                            <%-- Eval la "CropName" kuduthirukken, ithu thaan JOIN query-la irunthu varum --%>
                            <td><span class="crop-badge"><%# Eval("CropName") %></span></td>
                            <td style="font-weight:bold;"><%# Eval("DiseaseName") %></td>
                            <td style="color:#bbb; max-width:250px;"><%# Eval("Symptoms") %></td>
                            <td style="color:var(--neon); max-width:250px;"><%# Eval("Remedies") %></td>
                            <td>
                                <asp:LinkButton ID="lnkDel" runat="server" CommandName="Delete" CommandArgument='<%# Eval("DiseaseID") %>' CssClass="btn-delete" OnClientClick="return confirm('Delete panna varama?')">
                                    <i class="fas fa-trash-alt"></i>
                                </asp:LinkButton>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
    </form>
</body>
</html>