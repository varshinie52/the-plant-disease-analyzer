 <%@ Page Language="C#" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<script runat="server">
    // --- SQL Connection String ---
    string connStr = @"Data Source=.\SQLEXPRESS;Initial Catalog=PlantDB;Integrated Security=True";

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string username = txtLoginUser.Text.Trim();
        string password = txtLoginPass.Text.Trim();

        if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password)) {
            ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Please enter both Username and Password');", true);
            return;
        }

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT COUNT(*) FROM Users WHERE Username=@user AND Password=@pass";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@user", username);
            cmd.Parameters.AddWithValue("@pass", password);

            try {
                con.Open();
                int count = (int)cmd.ExecuteScalar();
                if (count > 0) {
                    Session["User"] = username;
                    Response.Redirect("home2.aspx");
                } else {
                    ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Invalid Credentials! Please check your Username and Password in Database.');", true);
                }
            }
            catch (Exception ex) {
                string errorMsg = ex.Message.Replace("'", "\"");
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Connection Error: " + errorMsg + "');", true);
            }
        }
    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            // Added @role parameter to the query
            string query = "INSERT INTO Users (Username, Email, Phone, Password, Role) VALUES (@user, @email, @phone, @pass, @role)";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@user", txtRegUser.Text.Trim());
            cmd.Parameters.AddWithValue("@email", txtRegEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@phone", txtRegPhone.Text.Trim());
            cmd.Parameters.AddWithValue("@pass", txtRegPass.Text.Trim());
            cmd.Parameters.AddWithValue("@role", ddlRole.SelectedValue);

            try {
                con.Open();
                int rows = cmd.ExecuteNonQuery();
                if(rows > 0) {
                    ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Account Created Successfully as " + ddlRole.SelectedValue + "! Now try to Login.');", true);
                    txtRegUser.Text = ""; txtRegEmail.Text = ""; txtRegPhone.Text = ""; txtRegPass.Text = "";
                    ddlRole.SelectedIndex = 0;
                }
            }
            catch (Exception ex) {
                string errorMsg = ex.Message.Replace("'", "\"");
                ScriptManager.RegisterStartupScript(this, GetType(), "showalert", "alert('Registration Error: " + errorMsg + "');", true);
            }
        }
    }
</script>

<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Plant Disease Analyzer</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body, html { height: 100%; overflow: hidden; background-color: #000; }

        .analyzer-container {
            height: 100vh; width: 100%; position: relative;
            display: flex; justify-content: center; align-items: center; background-color: #000;
        }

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
            padding: 30px 25px;
            border-radius: 25px;
            border: 1.5px solid rgba(0, 255, 0, 0.4);
            width: 320px;
            text-align: center;
            z-index: 10;
            position: relative;
            transition: border 0.3s ease;
        }

        .card-pulse { animation: pulseGlow 0.5s ease; }

        @keyframes pulseGlow {
            0% { border-color: rgba(0, 255, 0, 0.4); box-shadow: 0 0 0px #00FF00; }
            50% { border-color: #00FF00; box-shadow: 0 0 20px #00FF00; }
            100% { border-color: rgba(0, 255, 0, 0.4); box-shadow: 0 0 0px #00FF00; }
        }

        .icon-logo { font-size: 35px; margin-bottom: 8px; filter: drop-shadow(0 0 10px #00FF00); }
        h1 { color: #ffffff; font-weight: 600; font-size: 20px; letter-spacing: 1px; text-transform: uppercase; }
        .subtitle { color: #00FF00; font-size: 10px; letter-spacing: 3px; margin-bottom: 25px; text-transform: uppercase; font-weight: 600; }

        .tab-wrapper {
            display: flex; background: rgba(255, 255, 255, 0.05);
            border-radius: 12px; margin-bottom: 20px; position: relative; padding: 4px;
        }
        .tab {
            flex: 1; padding: 10px 0; color: #fff; font-size: 11px;
            cursor: pointer; z-index: 2; transition: 0.3s; font-weight: 600; letter-spacing: 1px;
        }
        .tab.active { color: #000; }
        
        .tab-bg {
            position: absolute; top: 4px; left: 4px;
            height: calc(100% - 8px); width: calc(50% - 4px);
            background: #00FF00; border-radius: 10px;
            transition: 0.4s cubic-bezier(0.68, -0.55, 0.265, 1.55);
            z-index: 1;
        }

        .form-container { position: relative; overflow: hidden; min-height: 310px; }
        
        .auth-form {
            width: 100%; transition: transform 0.5s cubic-bezier(0.4, 0, 0.2, 1), opacity 0.4s ease, filter 0.4s ease;
            opacity: 0; position: absolute; pointer-events: none;
            filter: blur(10px);
        }

        #loginSection { transform: translateX(-100px); }
        #registerSection { transform: translateX(100px); }

        .auth-form.active {
            opacity: 1; position: relative; transform: translateX(0) !important; 
            pointer-events: all; filter: blur(0px);
        }

        .form-group { margin-bottom: 12px; }
        .input-box {
            width: 100%; padding: 10px 15px; background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.2); border-radius: 10px;
            color: #fff; font-size: 13px; outline: none; transition: 0.3s;
        }
        .input-box:focus { border-color: #00FF00; background: rgba(0, 0, 0, 1); }

        /* Dropdown specific styling */
        select.input-box {
            appearance: none;
            cursor: pointer;
            background-color: rgba(0, 30, 0, 0.5);
        }
        select.input-box option {
            background: #111;
            color: #fff;
        }

        .btn-submit {
            width: 100%; padding: 12px; background: #00FF00; border: none;
            color: #000; border-radius: 10px; cursor: pointer;
            font-weight: 700; text-transform: uppercase; font-size: 11px;
            margin-top: 5px; transition: 0.3s; letter-spacing: 1px;
        }
        .btn-submit:hover { background: #4dff4d; box-shadow: 0 0 15px #00FF00; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="analyzer-container">
            <div class="login-card" id="card">
                <div class="icon-logo">🌿</div>
                <h1>PLANT HEALTH</h1>
                <p class="subtitle">Secure System</p>

                <div class="tab-wrapper">
                    <div class="tab-bg" id="tabBg"></div>
                    <div class="tab active" onclick="switchTab('login')">LOGIN</div>
                    <div class="tab" onclick="switchTab('register')">REGISTER</div>
                </div>

                <div class="form-container">
                    <div id="loginSection" class="auth-form active">
                        <div class="form-group">
                            <asp:TextBox ID="txtLoginUser" runat="server" CssClass="input-box" placeholder="User Name"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <asp:TextBox ID="txtLoginPass" runat="server" CssClass="input-box" placeholder="Password" TextMode="Password"></asp:TextBox>
                        </div>
                        <asp:Button ID="btnLogin" runat="server" Text="Initialize Login" CssClass="btn-submit" OnClick="btnLogin_Click" />
                    </div>

                    <div id="registerSection" class="auth-form">
                        <div class="form-group">
                            <asp:TextBox ID="txtRegUser" runat="server" CssClass="input-box" placeholder="User Name"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <asp:TextBox ID="txtRegEmail" runat="server" CssClass="input-box" placeholder="Email ID"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <asp:TextBox ID="txtRegPhone" runat="server" CssClass="input-box" placeholder="Phone Number"></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <asp:DropDownList ID="ddlRole" runat="server" CssClass="input-box">
                                <asp:ListItem Value="Farmer">Farmer</asp:ListItem>
                                <asp:ListItem Value="Researcher">Researcher</asp:ListItem>
                                <asp:ListItem Value="Student">Student</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="form-group">
                            <asp:TextBox ID="txtRegPass" runat="server" CssClass="input-box" placeholder="Password" TextMode="Password"></asp:TextBox>
                        </div>
                        <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="btn-submit" OnClick="btnRegister_Click" />
                    </div>
                </div>
            </div>
        </div>
    </form>

    <script>
        function switchTab(type) {
            const bg = document.getElementById('tabBg');
            const tabs = document.querySelectorAll('.tab');
            const card = document.getElementById('card');
            const loginSection = document.getElementById('loginSection');
            const registerSection = document.getElementById('registerSection');

            card.classList.remove('card-pulse');
            void card.offsetWidth; 
            card.classList.add('card-pulse');

            if(type === 'login') {
                bg.style.left = '4px';
                tabs[0].classList.add('active');
                tabs[1].classList.remove('active');
                registerSection.classList.remove('active');
                loginSection.classList.add('active');
            } else {
                bg.style.left = 'calc(50% - 4px)';
                tabs[1].classList.add('active');
                tabs[0].classList.remove('active');
                loginSection.classList.remove('active');
                registerSection.classList.add('active');
            }
        }
    </script>
</body>
</html>