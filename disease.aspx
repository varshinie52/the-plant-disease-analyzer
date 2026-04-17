 <%@ Page Language="C#" AutoEventWireup="true" Debug="true" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.Data" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin - Lab Management</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&family=Orbitron:wght@500&display=swap" rel="stylesheet">
    <style>
        :root { --neon: #39FF14; --bg: #050505; --card: #111111; --border: #222; }
        body { font-family: 'Poppins', sans-serif; background-color: var(--bg); color: white; padding: 30px; margin: 0; }
        .container { max-width: 1550px; margin: auto; }
        h2 { font-family: 'Orbitron'; color: var(--neon); letter-spacing: 3px; text-transform: uppercase; margin-bottom: 30px; }
        
        .glass-card { background: var(--card); padding: 30px; border-radius: 15px; border: 1px solid var(--border); margin-bottom: 40px; }
        
        .input-row { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin-bottom: 20px; }
        label { color: var(--neon); font-size: 10px; font-weight: 600; text-transform: uppercase; margin-bottom: 8px; display: block; }
        input, select, textarea { background: #1a1a1a; border: 1px solid #333; color: #fff; padding: 12px; border-radius: 6px; width: 100%; box-sizing: border-box; }
        
        .btn-neon { background: var(--neon); color: #000; border: none; padding: 18px; width: 100%; border-radius: 8px; font-weight: 700; cursor: pointer; font-family: 'Orbitron'; margin-top: 10px; text-transform: uppercase; }
        .btn-neon:hover { box-shadow: 0 0 20px rgba(57, 255, 20, 0.4); transform: translateY(-1px); }

        .custom-grid { width: 100%; border-collapse: collapse; background: var(--card); border-radius: 15px; margin-top: 20px; }
        .custom-grid th { color: var(--neon); padding: 15px; text-align: left; border-bottom: 2px solid var(--border); font-family: 'Orbitron'; font-size: 11px; background: #000; }
        .custom-grid td { padding: 15px; border-bottom: 1px solid var(--border); font-size: 12px; color: #ccc; }
        
        .action-cell { display: flex; flex-direction: column; gap: 8px; align-items: center; }
        .btn-action { font-family: 'Orbitron'; font-weight: bold; text-decoration: none; padding: 6px 0; border-radius: 4px; font-size: 10px; width: 70px; text-align: center; transition: 0.3s; }
        .btn-edit { color: #4facfe; border: 1px solid #4facfe; background: rgba(79, 172, 254, 0.1); }
        .btn-del { color: #ff4b2b; border: 1px solid #ff4b2b; background: rgba(255, 75, 43, 0.1); }
        .btn-save { color: var(--neon); border: 1px solid var(--neon); background: rgba(57, 255, 20, 0.1); }
        
        .details-small { font-size: 10px; color: #888; display: block; margin-top: 4px; line-height: 1.4; }
    </style>
</head>
<body>
    <form id="form1" runat="server" class="container">
        <h2>Laboratory Management</h2>

        <div class="glass-card">
            <div class="input-row">
                <div>
                    <label>Crop Selection</label>
                    <asp:DropDownList ID="ddlCrops" runat="server">
                        <asp:ListItem Value="1">Beans</asp:ListItem>
                        <asp:ListItem Value="2">Brinjal</asp:ListItem>
                        <asp:ListItem Value="3">Carrot</asp:ListItem>
                        <asp:ListItem Value="4">Cauliflower</asp:ListItem>
                        <asp:ListItem Value="5">Cucumber</asp:ListItem>
                        <asp:ListItem Value="6">Chilli</asp:ListItem>
                        <asp:ListItem Value="7">Radish</asp:ListItem>
                        <asp:ListItem Value="8">Onion</asp:ListItem>
                        <asp:ListItem Value="9">Tomato</asp:ListItem>
                        <asp:ListItem Value="10">Potato</asp:ListItem>
                        <asp:ListItem Value="11">Okra</asp:ListItem>
                        <asp:ListItem Value="12">Cabbage</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div>
                    <label>Disease Name</label>
                    <asp:TextBox ID="txtDisease" runat="server"></asp:TextBox>
                </div>
                <div>
                    <label>Medicine Name</label>
                    <asp:TextBox ID="txtMed" runat="server"></asp:TextBox>
                </div>
                <div>
                    <label>RGB Color</label>
                    <div style="display:flex; gap:5px;">
                        <asp:TextBox ID="txtR" runat="server" placeholder="R"></asp:TextBox>
                        <asp:TextBox ID="txtG" runat="server" placeholder="G"></asp:TextBox>
                        <asp:TextBox ID="txtB" runat="server" placeholder="B"></asp:TextBox>
                    </div>
                </div>
            </div>

            <div class="input-row" style="grid-template-columns: 1fr 1fr 1fr;">
                <div><label>Medicine Description</label><asp:TextBox ID="txtMedDesc" runat="server" TextMode="MultiLine" Rows="2"></asp:TextBox></div>
                <div><label>Symptoms</label><asp:TextBox ID="txtSym" runat="server" TextMode="MultiLine" Rows="2"></asp:TextBox></div>
                <div><label>Remedies</label><asp:TextBox ID="txtRem" runat="server" TextMode="MultiLine" Rows="2"></asp:TextBox></div>
            </div>
            <asp:Button ID="btnAdd" runat="server" Text="Save Entry" CssClass="btn-neon" OnClick="btnAdd_Click" />
        </div>

        <asp:GridView ID="gvAll" runat="server" AutoGenerateColumns="False" CssClass="custom-grid" 
            DataKeyNames="DiseaseID" OnRowDeleting="gvAll_RowDeleting" 
            OnRowEditing="gvAll_RowEditing" OnRowCancelingEdit="gvAll_RowCancelingEdit" 
            OnRowUpdating="gvAll_RowUpdating">
            <Columns>
                <asp:TemplateField HeaderText="S.No"><ItemTemplate><%# Container.DataItemIndex + 1 %></ItemTemplate></asp:TemplateField>
                
                <asp:BoundField DataField="CropName" HeaderText="Crop" ReadOnly="True" />
                <asp:BoundField DataField="DiseaseName" HeaderText="Pathogen" />
                
                <asp:TemplateField HeaderText="Medicine Details">
                    <ItemTemplate>
                        <strong style="color:var(--neon);"><%# Eval("MedicineName") %></strong>
                        <span class="details-small"><%# Eval("MedicineDescription") %></span>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Symptoms">
                    <ItemTemplate>
                        <span class="details-small"><%# Eval("TriggerSymptoms") %></span>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:BoundField DataField="Remedies" HeaderText="Remedies" />

                <asp:TemplateField HeaderText="RGB Color">
                    <ItemTemplate>
                        <div style='<%# "width:15px;height:15px;display:inline-block;border:1px solid #444;background-color:rgb(" + Eval("ColorR") + "," + Eval("ColorG") + "," + Eval("ColorB") + ");" %>'></div>
                        <span style="font-size:10px; color:#666; margin-left:5px;">(<%# Eval("ColorR") %>,<%# Eval("ColorG") %>,<%# Eval("ColorB") %>)</span>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <div class="action-cell">
                            <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" Text="EDIT" CssClass="btn-action btn-edit" />
                            <asp:LinkButton ID="btnDel" runat="server" CommandName="Delete" Text="DEL" CssClass="btn-action btn-del" OnClientClick="return confirm('Delete?');" />
                        </div>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <div class="action-cell">
                            <asp:LinkButton ID="btnUpd" runat="server" CommandName="Update" Text="SAVE" CssClass="btn-action btn-save" />
                            <asp:LinkButton ID="btnCan" runat="server" CommandName="Cancel" Text="X" CssClass="btn-action btn-del" />
                        </div>
                    </EditItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

        <script runat="server">
            string connectionString = @"Data Source=.\SQLEXPRESS;Initial Catalog=PlantDB;Integrated Security=True;";

            protected void Page_Load(object sender, EventArgs e) {
                if (!IsPostBack) { BindGrid(); }
            }

            void BindGrid() {
                using (SqlConnection con = new SqlConnection(connectionString)) {
                    SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Dis ORDER BY DiseaseID DESC", con);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvAll.DataSource = dt;
                    gvAll.DataBind();
                }
            }

            protected void btnAdd_Click(object sender, EventArgs e) {
                try {
                    using (SqlConnection con = new SqlConnection(connectionString)) {
                        string sql = @"INSERT INTO Dis (CropID, CropName, DiseaseName, TriggerSymptoms, MedicineName, MedicineDescription, Remedies, ColorR, ColorG, ColorB, Status, DateAdded) 
                                       VALUES (@cid, @cn, @dn, @ts, @mn, @md, @rm, @cr, @cg, @cb, 'Active', GETDATE())";
                        SqlCommand cmd = new SqlCommand(sql, con);
                        cmd.Parameters.AddWithValue("@cid", ddlCrops.SelectedValue); 
                        cmd.Parameters.AddWithValue("@cn", ddlCrops.SelectedItem.Text);
                        cmd.Parameters.AddWithValue("@dn", txtDisease.Text.Trim());
                        cmd.Parameters.AddWithValue("@ts", txtSym.Text.Trim());
                        cmd.Parameters.AddWithValue("@mn", txtMed.Text.Trim());
                        cmd.Parameters.AddWithValue("@md", txtMedDesc.Text.Trim());
                        cmd.Parameters.AddWithValue("@rm", txtRem.Text.Trim());
                        cmd.Parameters.AddWithValue("@cr", string.IsNullOrEmpty(txtR.Text) ? "0" : txtR.Text.Trim());
                        cmd.Parameters.AddWithValue("@cg", string.IsNullOrEmpty(txtG.Text) ? "0" : txtG.Text.Trim());
                        cmd.Parameters.AddWithValue("@cb", string.IsNullOrEmpty(txtB.Text) ? "0" : txtB.Text.Trim());
                        
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                    BindGrid();
                    txtDisease.Text = txtSym.Text = txtMed.Text = txtRem.Text = txtMedDesc.Text = txtR.Text = txtG.Text = txtB.Text = "";
                } catch (Exception ex) {
                    Response.Write("<script>alert('Error: " + ex.Message.Replace("'", "") + "');</" + "script>");
                }
            }

            protected void gvAll_RowEditing(object sender, GridViewEditEventArgs e) { gvAll.EditIndex = e.NewEditIndex; BindGrid(); }
            protected void gvAll_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e) { gvAll.EditIndex = -1; BindGrid(); }
            protected void gvAll_RowUpdating(object sender, GridViewUpdateEventArgs e) { gvAll.EditIndex = -1; BindGrid(); }
            protected void gvAll_RowDeleting(object sender, GridViewDeleteEventArgs e) {
                int id = Convert.ToInt32(gvAll.DataKeys[e.RowIndex].Value);
                using (SqlConnection con = new SqlConnection(connectionString)) {
                    SqlCommand cmd = new SqlCommand("DELETE FROM Dis WHERE DiseaseID=@id", con);
                    cmd.Parameters.AddWithValue("@id", id);
                    con.Open(); cmd.ExecuteNonQuery();
                }
                BindGrid();
            }
        </script>
    </form>
</body>
</html>