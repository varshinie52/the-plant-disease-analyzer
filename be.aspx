 <%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data.SqlClient" %>
<%@ Import Namespace="System.Data" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Manage Diseases</title>
    <style>
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ccc; padding: 6px; text-align: left; }
        th { background-color: #eee; }
        input, textarea, select { width: 100%; }
        button { padding: 5px 10px; margin: 2px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Manage Diseases</h2>

        <!-- Add New Disease -->
        <h3>Add New Disease</h3>
        Crop Name:
        <asp:DropDownList ID="ddlCrops" runat="server"></asp:DropDownList><br /><br />
        Disease Name:
        <asp:TextBox ID="txtDiseaseName" runat="server"></asp:TextBox><br /><br />
        Trigger Symptoms:
        <asp:TextBox ID="txtTriggerSymptoms" runat="server" TextMode="MultiLine" Rows="2"></asp:TextBox><br /><br />
        Medicine Name:
        <asp:TextBox ID="txtMedicineName" runat="server"></asp:TextBox><br /><br />
        Medicine Description:
        <asp:TextBox ID="txtMedicineDescription" runat="server" TextMode="MultiLine" Rows="2"></asp:TextBox><br /><br />
        Remedies:
        <asp:TextBox ID="txtRemedies" runat="server" TextMode="MultiLine" Rows="2"></asp:TextBox><br /><br />
        <asp:Button ID="btnAdd" runat="server" Text="Add Disease" OnClick="btnAdd_Click" /><br /><br />

        <hr />

        <!-- Existing Diseases Table -->
        <h3>Existing Diseases</h3>
        <asp:GridView ID="gvDiseases" runat="server" AutoGenerateColumns="False" Width="100%" OnRowCommand="gvDiseases_RowCommand">
            <Columns>
                <asp:BoundField DataField="DiseaseID" HeaderText="ID" ReadOnly="True" />
                <asp:BoundField DataField="CropID" HeaderText="Crop ID" ReadOnly="True" />
                <asp:BoundField DataField="CropName" HeaderText="Crop" ReadOnly="True" />
                <asp:BoundField DataField="DiseaseName" HeaderText="Disease Name" />
                <asp:BoundField DataField="TriggerSymptoms" HeaderText="Trigger Symptoms" />
                <asp:BoundField DataField="MedicineName" HeaderText="Medicine Name" />
                <asp:BoundField DataField="MedicineDescription" HeaderText="Medicine Description" />
                <asp:BoundField DataField="Remedies" HeaderText="Remedies" />
                <asp:ButtonField Text="Update" CommandName="Update" />
                <asp:ButtonField Text="Delete" CommandName="Delete" />
            </Columns>
        </asp:GridView>

        <script runat="server">
            string connString = @"Data Source=.\SQLEXPRESS;Initial Catalog=PlantDB;Integrated Security=True;";

            protected void Page_Load(object sender, EventArgs e)
            {
                if (!IsPostBack)
                {
                    LoadCrops();
                    LoadDiseases();
                }
            }

            void LoadCrops()
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    SqlCommand cmd = new SqlCommand("SELECT DISTINCT CropID, CropName FROM Dis", conn);
                    conn.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    ddlCrops.Items.Clear();
                    while (dr.Read())
                    {
                        ddlCrops.Items.Add(new ListItem(dr["CropName"].ToString(), dr["CropID"].ToString()));
                    }
                }
            }

            void LoadDiseases()
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    SqlDataAdapter da = new SqlDataAdapter(
                        "SELECT DiseaseID, CropID, CropName, DiseaseName, TriggerSymptoms, MedicineName, MedicineDescription, Remedies FROM Dis", conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvDiseases.DataSource = dt;
                    gvDiseases.DataBind();
                }
            }

            protected void btnAdd_Click(object sender, EventArgs e)
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    SqlCommand cmd = new SqlCommand(
                        @"INSERT INTO Dis (CropID, CropName, DiseaseName, TriggerSymptoms, MedicineName, MedicineDescription, Remedies, Status, DateAdded) 
                          VALUES (@cid, @cname, @dname, @trig, @med, @meddesc, @rem, 'Active', GETDATE())", conn);

                    cmd.Parameters.AddWithValue("@cid", ddlCrops.SelectedValue);
                    cmd.Parameters.AddWithValue("@cname", ddlCrops.SelectedItem.Text);
                    cmd.Parameters.AddWithValue("@dname", txtDiseaseName.Text.Trim());
                    cmd.Parameters.AddWithValue("@trig", txtTriggerSymptoms.Text.Trim());
                    cmd.Parameters.AddWithValue("@med", txtMedicineName.Text.Trim());
                    cmd.Parameters.AddWithValue("@meddesc", txtMedicineDescription.Text.Trim());
                    cmd.Parameters.AddWithValue("@rem", txtRemedies.Text.Trim());

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
                LoadDiseases();
                txtDiseaseName.Text = txtTriggerSymptoms.Text = txtMedicineName.Text = txtMedicineDescription.Text = txtRemedies.Text = "";
            }

            protected void gvDiseases_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
            {
                int index = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = gvDiseases.Rows[index];
                int id = Convert.ToInt32(row.Cells[0].Text);

                if (e.CommandName == "Delete")
                {
                    using (SqlConnection conn = new SqlConnection(connString))
                    {
                        SqlCommand cmd = new SqlCommand("DELETE FROM Dis WHERE DiseaseID=@id", conn);
                        cmd.Parameters.AddWithValue("@id", id);
                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                    LoadDiseases();
                }
                else if (e.CommandName == "Update")
                {
                    // Update Fields
                    TextBox txtTrig = (TextBox)row.Cells[4].Controls[0];
                    TextBox txtMed = (TextBox)row.Cells[6].Controls[0];
                    TextBox txtMedDesc = (TextBox)row.Cells[7].Controls[0];
                    TextBox txtRem = (TextBox)row.Cells[8].Controls[0];

                    using (SqlConnection conn = new SqlConnection(connString))
                    {
                        SqlCommand cmd = new SqlCommand(
                            @"UPDATE Dis SET TriggerSymptoms=@tr, MedicineName=@mn, MedicineDescription=@md, Remedies=@rm 
                              WHERE DiseaseID=@id", conn);
                        cmd.Parameters.AddWithValue("@tr", txtTrig.Text.Trim());
                        cmd.Parameters.AddWithValue("@mn", txtMed.Text.Trim());
                        cmd.Parameters.AddWithValue("@md", txtMedDesc.Text.Trim());
                        cmd.Parameters.AddWithValue("@rm", txtRem.Text.Trim());
                        cmd.Parameters.AddWithValue("@id", id);
                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                    LoadDiseases();
                }
            }
        </script>
    </form>
</body>
</html>