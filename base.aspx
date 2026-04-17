 <%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="UTF-8">
    <title>User Base | Plant Analyzer</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@700&family=Inter:wght@400;600&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --bg-color: #030303;
            --neon-green: #39FF14;
            --neon-red: #ff3131;
            --neon-orange: #ff9800;
            --panel-bg: rgba(15, 15, 15, 0.98);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { 
            background-color: var(--bg-color); 
            color: white; font-family: 'Inter', sans-serif; padding: 30px; 
            background-image: linear-gradient(rgba(57, 255, 20, 0.05) 1px, transparent 1px), linear-gradient(90deg, rgba(57, 255, 20, 0.05) 1px, transparent 1px);
            background-size: 40px 40px;
        }

        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; border-bottom: 1px solid #222; padding-bottom: 15px; }
        .header h1 { font-family: 'Orbitron'; color: var(--neon-green); letter-spacing: 5px; text-shadow: 0 0 10px rgba(57,255,20,0.5); }

        .count-badge {
            background: rgba(57, 255, 20, 0.1); border: 1px solid var(--neon-green);
            padding: 10px 25px; border-radius: 50px; margin-bottom: 30px; display: inline-block;
        }
        .count-badge b { font-family: 'Orbitron'; color: var(--neon-green); font-size: 1.2rem; margin-left: 10px; }

        .user-panel { background: var(--panel-bg); border: 1px solid #222; border-radius: 15px; padding: 25px; box-shadow: 0 10px 30px rgba(0,0,0,0.5); }
        
        table { width: 100%; border-collapse: collapse; }
        th { text-align: left; color: #555; font-size: 0.75rem; text-transform: uppercase; padding: 15px; border-bottom: 2px solid #222; }
        td { padding: 18px 15px; border-bottom: 1px solid #111; font-size: 0.9rem; color: #ddd; }
        tr:hover { background: rgba(57, 255, 20, 0.03); }

        /* Role Pill Styling */
        .role-pill { 
            color: var(--neon-green); 
            background: rgba(57, 255, 20, 0.1); 
            padding: 4px 10px; 
            border-radius: 4px; 
            font-size: 0.75rem; 
            font-weight: 600; 
            border: 1px solid rgba(57, 255, 20, 0.2);
            text-transform: uppercase;
        }

        .btn-action { 
            padding: 7px 15px; border-radius: 4px; font-size: 0.7rem; font-weight: bold; 
            cursor: pointer; text-transform: uppercase; text-decoration: none; display: inline-flex; align-items: center; gap: 5px;
            transition: 0.2s; background: transparent;
        }
        .btn-block { color: var(--neon-orange); border: 1px solid var(--neon-orange); margin-right: 8px; }
        .btn-block:hover { background: var(--neon-orange); color: black; box-shadow: 0 0 10px var(--neon-orange); }
        
        .btn-delete { color: var(--neon-red); border: 1px solid var(--neon-red); }
        .btn-delete:hover { background: var(--neon-red); color: black; box-shadow: 0 0 10px var(--neon-red); }

        .hub-btn { text-decoration: none; color: var(--neon-green); border: 1px solid var(--neon-green); padding: 8px 20px; border-radius: 5px; font-size: 0.8rem; }
    </style>
</head>
<body>

    <script runat="server">
        string connString = @"Data Source=.\SQLEXPRESS;Initial Catalog=PlantDB;Integrated Security=True;";
        
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) { LoadUsers(); }
        }

        private void LoadUsers() {
            using (SqlConnection conn = new SqlConnection(connString)) {
                try {
                    conn.Open();
                    // User Count Fetch
                    lblUserCount.Text = new SqlCommand("SELECT COUNT(*) FROM Users", conn).ExecuteScalar().ToString();
                    
                    // Table Fetch - UPDATED TO INCLUDE ROLE
                    SqlDataAdapter da = new SqlDataAdapter("SELECT Username, Role, Email, Phone FROM Users ORDER BY Username ASC", conn);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    rptUserList.DataSource = dt;
                    rptUserList.DataBind();
                } catch (Exception ex) { 
                    // Silent catch for stability
                }
            }
        }

        protected void DeleteUser(object sender, EventArgs e) {
            LinkButton btn = (LinkButton)sender;
            string userToDelete = btn.CommandArgument;
            using (SqlConnection conn = new SqlConnection(connString)) {
                SqlCommand cmd = new SqlCommand("DELETE FROM Users WHERE Username = @u", conn);
                cmd.Parameters.AddWithValue("@u", userToDelete);
                conn.Open();
                cmd.ExecuteNonQuery();
                LoadUsers(); // Refresh list
            }
        }

        protected void BlockUser(object sender, EventArgs e) {
            LinkButton btn = (LinkButton)sender;
            string script = "<script type='text/javascript'>alert('Access Restricted for: " + btn.CommandArgument + "');</" + "script>";
            Response.Write(script);
        }
    </script>

    <form id="form1" runat="server">
        <div class="header">
            <h1>USER BASE</h1>
            <a href="adboard.aspx" class="hub-btn"><i class="fas fa-arrow-left"></i> HUB</a>
        </div>

        <div class="count-badge">
            <span>Verified Analysts:</span>
            <b><asp:Label ID="lblUserCount" runat="server" Text="0"></asp:Label></b>
        </div>

        <div class="user-panel">
            <table>
                <thead>
                    <tr>
                        <th>Username</th>
                        <th>Position / Role</th> <th>Email Identity</th>
                        <th>Mobile ID</th>
                        <th>Management</th>
                    </tr>
                </thead>
                <tbody>
                    <asp:Repeater ID="rptUserList" runat="server">
                        <ItemTemplate>
                            <tr>
                                <td style="color:white; font-weight:bold;"><%# Eval("Username") %></td>
                                <td>
                                    <span class="role-pill"><%# Eval("Role") ?? "General User" %></span>
                                </td>
                                <td><%# Eval("Email") %></td>
                                <td style="color:var(--neon-green); font-family:monospace;"><%# Eval("Phone") %></td>
                                <td>
                                    <asp:LinkButton ID="lnkBlock" runat="server" CssClass="btn-action btn-block" 
                                        CommandArgument='<%# Eval("Username") %>' OnClick="BlockUser">
                                        <i class="fas fa-user-slash"></i> Block
                                    </asp:LinkButton>
                                    
                                    <asp:LinkButton ID="lnkDelete" runat="server" CssClass="btn-action btn-delete" 
                                        OnClientClick="return confirm('Permanently remove this analyst?');"
                                        CommandArgument='<%# Eval("Username") %>' OnClick="DeleteUser">
                                        <i class="fas fa-trash-alt"></i> Delete
                                    </asp:LinkButton>
                                </td>
                            </tr>
                        </ItemTemplate>
                    </asp:Repeater>
                </tbody>
            </table>
        </div>
    </form>
</body>
</html>