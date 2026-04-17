  <%@ Page Language="C#" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<script runat="server">
    // Unnoda connection string-a touch pannala
    string connStr = @"Data Source=.\SQLEXPRESS;Initial Catalog=PlantDB;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack) 
        { 
            EnsureDefaultCrops(); // Default crops irukanu check pannum
            BindCrops(); 
        }
    }

    // Database empty-ah iruntha intha 12 vegetables-a add pannum
    void EnsureDefaultCrops()
    {
        string[] defaultCrops = { "Onion", "Radish", "Okra", "Tomato", "Potato", "Cucumber", "Carrot", "Cauliflower", "Brinjal", "Beans", "Chilli", "Cabbage" };
        
        using (SqlConnection con = new SqlConnection(connStr))
        {
            con.Open();
            foreach (string crop in defaultCrops)
            {
                // Crop munnadiye irukanu check pannum
                SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM Specimens WHERE CropName = @name", con);
                checkCmd.Parameters.AddWithValue("@name", crop);
                int count = (int)checkCmd.ExecuteScalar();

                if (count == 0)
                {
                    SqlCommand insertCmd = new SqlCommand("INSERT INTO Specimens (CropName) VALUES (@name)", con);
                    insertCmd.Parameters.AddWithValue("@name", crop);
                    insertCmd.ExecuteNonQuery();
                }
            }
        }
    }

    void BindCrops()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM Specimens ORDER BY CropName", con);
            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            sda.Fill(dt);
            rptCrops.DataSource = dt;
            rptCrops.DataBind();
        }
    }

    protected void btnAdd_Click(object sender, EventArgs e)
    {
        if (!string.IsNullOrEmpty(txtCropName.Text) && txtCropName.Text.Trim() != "")
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("INSERT INTO Specimens (CropName) VALUES (@name)", con);
                cmd.Parameters.AddWithValue("@name", txtCropName.Text.Trim());
                con.Open();
                cmd.ExecuteNonQuery();
            }
            txtCropName.Text = "";
            BindCrops();
        }
    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            SqlCommand cmd = new SqlCommand("UPDATE Specimens SET CropName = @name WHERE CropID = @id", con);
            cmd.Parameters.AddWithValue("@name", txtEditName.Text.Trim());
            cmd.Parameters.AddWithValue("@id", hfEditID.Value);
            con.Open();
            cmd.ExecuteNonQuery();
        }
        BindCrops();
    }

    protected void rptCrops_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "Delete")
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM Specimens WHERE CropID = @id", con);
                cmd.Parameters.AddWithValue("@id", e.CommandArgument);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            BindCrops();
        }
    }
</script>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Specimens | Plant Analyzer</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root { --bg: #030303; --card: #0f0f0f; --neon: #39FF14; --red: #ff3131; }
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Inter', sans-serif; }
        body { background-color: var(--bg); color: #fff; padding: 40px; }
        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 40px; }
        .header h1 { letter-spacing: 4px; font-weight: 900; text-transform: uppercase; font-size: 2rem; }
        .add-crop-box { background: var(--card); border: 1px dashed var(--neon); padding: 30px; border-radius: 15px; margin-bottom: 40px; display: flex; gap: 20px; align-items: flex-end; }
        .input-group { display: flex; flex-direction: column; gap: 10px; flex-grow: 1; }
        .input-group label { font-size: 0.8rem; color: var(--neon); font-weight: bold; }
        .txt-input { background: #111; border: 1px solid #333; padding: 12px; color: #fff; border-radius: 5px; outline: none; }
        .btn-add { background: var(--neon); color: #000; border: none; padding: 12px 25px; border-radius: 5px; font-weight: bold; cursor: pointer; transition: 0.3s; height: 45px; }
        .crop-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 20px; }
        .crop-card { background: var(--card); border: 1px solid #1a1a1a; padding: 20px; border-radius: 15px; display: flex; justify-content: space-between; align-items: center; transition: 0.4s; }
        .crop-card:hover { border-color: var(--neon); background: rgba(57, 255, 20, 0.05); }
        .crop-info { display: flex; align-items: center; gap: 15px; }
        .crop-info i { color: var(--neon); font-size: 1.5rem; }
        .crop-name { font-weight: bold; font-size: 1.2rem; }
        .btn-action { background: #111; border: 1px solid #333; color: #fff; padding: 8px; border-radius: 5px; cursor: pointer; transition: 0.3s; }
        .btn-edit:hover { color: var(--neon); border-color: var(--neon); }
        .btn-delete:hover { color: var(--red); border-color: var(--red); }
        .modal { display: none; position: fixed; z-index: 1000; left: 0; top: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.8); backdrop-filter: blur(5px); }
        .modal-content { background: var(--card); border: 1px solid var(--neon); margin: 15% auto; padding: 30px; width: 400px; border-radius: 20px; position: relative; }
        .close { position: absolute; right: 20px; top: 15px; color: #888; cursor: pointer; font-size: 24px; }
        .back-link { color: var(--neon); text-decoration: none; font-size: 0.8rem; border: 1px solid var(--neon); padding: 10px 20px; border-radius: 5px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="header">
            <h1><i class="fas fa-seedling" style="color:var(--neon); margin-right:15px;"></i>SPECIMENS</h1>
            <a href="ControlCenter.aspx" class="back-link"><i class="fas fa-arrow-left"></i> BACK</a>
        </div>

        <div class="add-crop-box">
            <div class="input-group">
                <label>NEW VEGETABLE NAME</label>
                <asp:TextBox ID="txtCropName" runat="server" CssClass="txt-input" placeholder="e.g. Radish, Tomato..."></asp:TextBox>
            </div>
            <asp:Button ID="btnAdd" runat="server" Text="+ ADD SPECIMEN" CssClass="btn-add" OnClick="btnAdd_Click" />
        </div>

        <div class="crop-grid">
            <asp:Repeater ID="rptCrops" runat="server" OnItemCommand="rptCrops_ItemCommand">
                <ItemTemplate>
                    <div class="crop-card">
                        <div class="crop-info">
                            <i class="fas fa-leaf"></i>
                            <span class="crop-name"><%# Eval("CropName") %></span>
                        </div>
                        <div class="crop-actions">
                            <button type="button" class="btn-action btn-edit" onclick="openEditModal('<%# Eval("CropID") %>', '<%# Eval("CropName") %>')">
                                <i class="fas fa-edit"></i>
                            </button>
                            <asp:LinkButton ID="lnkDel" runat="server" CommandName="Delete" CommandArgument='<%# Eval("CropID") %>' CssClass="btn-action btn-delete" OnClientClick="return confirm('Delete panna varama?')">
                                <i class="fas fa-trash"></i>
                            </asp:LinkButton>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <div id="editModal" class="modal">
            <div class="modal-content">
                <span class="close" onclick="closeModal()">&times;</span>
                <h3 style="color:var(--neon); margin-bottom:20px;">Edit Specimen</h3>
                <asp:HiddenField ID="hfEditID" runat="server" />
                <div class="input-group">
                    <label>VEGETABLE NAME</label>
                    <asp:TextBox ID="txtEditName" runat="server" CssClass="txt-input"></asp:TextBox>
                </div>
                <br />
                <asp:Button ID="btnUpdate" runat="server" Text="SAVE CHANGES" CssClass="btn-add" style="width:100%;" OnClick="btnUpdate_Click" />
            </div>
        </div>
    </form>

    <script>
        function openEditModal(id, name) {
            document.getElementById('<%= hfEditID.ClientID %>').value = id;
            document.getElementById('<%= txtEditName.ClientID %>').value = name;
            document.getElementById('editModal').style.display = "block";
        }
        function closeModal() {
            document.getElementById('editModal').style.display = "none";
        }
    </script>
</body>
</html>