 <%@ Page Language="C#" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<script runat="server">
    // --- SQL Connection String ---
    string connStr = @"Data Source=.\SQLEXPRESS;Initial Catalog=PlantDB;Integrated Security=True";

    protected void btnAdminLogin_Click(object sender, EventArgs e)
    {
        string username = txtAdminUser.Text.Trim();
        string password = txtAdminPass.Text.Trim();

        using (SqlConnection con = new SqlConnection(connStr))
        {
            // Admins table-la check panrom
            string query = "SELECT COUNT(*) FROM AdminsLogin WHERE AdminUser=@user AND AdminPass=@pass";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@user", username);
            cmd.Parameters.AddWithValue("@pass", password);

            try {
                con.Open();
                int count = (int)cmd.ExecuteScalar();
                if (count > 0) {
                    Session["Admin"] = username;
                    Response.Redirect("Adboard.aspx");
                } else {
                    ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Access Denied: Invalid Admin Credentials');", true);
                }
            }
            catch (Exception ex) {
                Response.Write("System Error: " + ex.Message);
            }
        }
    }
</script>

<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Access | Plant Disease Analyzer</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body, html { height: 100%; overflow: hidden; background-color: #000; }

        .analyzer-container {
            height: 100vh; width: 100%; position: relative;
            display: flex; justify-content: center; align-items: center; background-color: #000;
        }

        /* --- THE ORIGINAL PURE GREEN SCANNING LASER --- */
        .analyzer-container::after {
            content: ""; position: absolute; top: 0; left: 0; width: 100%; height: 4px; 
            background: #00FF00; box-shadow: 0 0 20px 4px #00FF00, 0 0 40px 10px rgba(0, 255, 0, 0.5);
            animation: moveScan 4s linear infinite; z-index: 5;
        }

        @keyframes moveScan {
            0% { top: 0%; opacity: 0; }
            10% { opacity: 1; }
            90% { opacity: 1; }
            100% { top: 100%; opacity: 0; }
        }

        .login-card {
            background: rgba(0, 0, 0, 0.95);
            backdrop-filter: blur(15px);
            padding: 40px 25px;
            border-radius: 25px;
            border: 1.5px solid rgba(0, 255, 0, 0.6); /* Slightly brighter for admin */
            width: 320px;
            text-align: center;
            z-index: 10;
            position: relative;
        }

        .icon-logo { font-size: 40px; margin-bottom: 10px; filter: drop-shadow(0 0 15px #00FF00); }
        h1 { color: #ffffff; font-weight: 600; font-size: 22px; letter-spacing: 2px; text-transform: uppercase; }
        .subtitle { color: #00FF00; font-size: 11px; letter-spacing: 4px; margin-bottom: 30px; text-transform: uppercase; font-weight: 700; }

        .form-group { margin-bottom: 20px; }
        .input-box {
            width: 100%; padding: 14px 15px; background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(0, 255, 0, 0.3); border-radius: 12px;
            color: #fff; font-size: 14px; outline: none; transition: 0.3s;
        }
        .input-box:focus { border-color: #00FF00; background: rgba(0, 0, 0, 1); box-shadow: 0 0 10px rgba(0, 255, 0, 0.2); }

        .btn-submit {
            width: 100%; padding: 14px; background: #00FF00; border: none;
            color: #000; border-radius: 12px; cursor: pointer;
            font-weight: 800; text-transform: uppercase; font-size: 12px;
            margin-top: 10px; transition: 0.3s; letter-spacing: 1.5px;
        }
        .btn-submit:hover { background: #4dff4d; box-shadow: 0 0 25px #00FF00; transform: translateY(-2px); }
        
        .security-tag { color: rgba(255, 255, 255, 0.4); font-size: 9px; margin-top: 20px; text-transform: uppercase; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="analyzer-container">
            <div class="login-card">
                <div class="icon-logo">🔐</div>
                <h1>ADMIN PANEL</h1>
                <p class="subtitle">Secure Terminal</p>

                <div class="form-container">
                    <div class="form-group">
                        <asp:TextBox ID="txtAdminUser" runat="server" CssClass="input-box" placeholder="Admin ID"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <asp:TextBox ID="txtAdminPass" runat="server" CssClass="input-box" placeholder="Access Code" TextMode="Password"></asp:TextBox>
                    </div>
                    <asp:Button ID="btnAdminLogin" runat="server" Text="Authorize Access" CssClass="btn-submit" OnClick="btnAdminLogin_Click" />
                </div>
                
                <p class="security-tag">Authorized Personnel Only</p>
            </div>
        </div>
    </form>
</body>
</html>