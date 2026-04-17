 <%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<!DOCTYPE html>
<script runat="server">
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            // Connection string for PlantDB (ensure SQL Express is running)
            string connStr = "Data Source=.\\SQLEXPRESS;Initial Catalog=PlantDB;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(connStr))
            {
                // Note: Ensure your 'Feedback' table has columns Name, Message, and optional DateSubmitted
                string query = "INSERT INTO Feedback(Name, Message, DateSubmitted) VALUES(@name, @msg, GETDATE())";
                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@name", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@msg", txtMessage.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                lblMsg.Text = "✓ Feedback Submitted Successfully!";
                lblMsg.ForeColor = System.Drawing.Color.LimeGreen;
                txtName.Text = "";
                txtMessage.Text = "";
            }
        }
        catch (Exception ex)
        {
            lblMsg.Text = "✗ Error: " + ex.Message;
            lblMsg.ForeColor = System.Drawing.Color.Red;
        }
    }
</script>

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="UTF-8" />
    <title>Feedback | Plant Health Analyzer</title>
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@600&family=Poppins:wght@300;400&display=swap" rel="stylesheet" />
    <style>
        :root {
            --bg-color: #030303;
            --neon-green: #39FF14;
            --dark-panel: #0a0a0a;
            --border-color: rgba(57, 255, 20, 0.2);
            --input-bg: rgba(255, 255, 255, 0.04);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        
        body { 
            background-color: var(--bg-color); 
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            /* Subtle grid background, matches other analytics pages */
            background-image: linear-gradient(rgba(57, 255, 20, 0.03) 1px, transparent 1px), linear-gradient(90deg, rgba(57, 255, 20, 0.03) 1px, transparent 1px);
            background-size: 30px 30px;
        }

        .feedback-box {
            width: 460px;
            background: rgba(10, 10, 10, 0.98);
            padding: 45px 40px;
            border-radius: 24px;
            border: 1px solid var(--border-color);
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.8), 0 0 15px rgba(57, 255, 20, 0.05);
            text-align: center;
            position: relative;
            /* Subtle entry animation */
            animation: formEntry 0.6s ease-out;
        }

        @keyframes formEntry {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h2 { 
            font-family: 'Orbitron', sans-serif;
            color: var(--neon-green); 
            margin-bottom: 35px; 
            letter-spacing: 2.5px;
            text-shadow: 0 0 15px rgba(57, 255, 20, 0.4);
            text-transform: uppercase;
        }

        .input-group { margin-bottom: 22px; text-align: left; }
        
        .label-text { 
            display: block; 
            color: var(--neon-green); 
            font-size: 11px; 
            text-transform: uppercase; 
            letter-spacing: 1.5px; 
            margin-bottom: 9px;
            margin-left: 6px;
            font-weight: 600;
        }

        .input-field {
            width: 100%;
            padding: 14px 18px;
            background: var(--input-bg);
            border: 1px solid rgba(255, 255, 255, 0.08);
            border-radius: 12px;
            color: #ffffff;
            outline: none;
            transition: 0.3s ease;
            font-size: 14px;
        }

        /* Pure input glow on focus - NO LASER */
        .input-field:focus {
            border-color: var(--neon-green);
            background: rgba(0, 0, 0, 0.8);
            box-shadow: 0 0 15px rgba(57, 255, 20, 0.2), inset 0 0 5px rgba(57, 255, 20, 0.1);
        }

        /* Multiline specific styling */
        .txt-msg { resize: none; line-height: 1.5; }

        .btn-submit {
            width: 100%;
            background: var(--neon-green);
            color: #000;
            padding: 16px;
            border: none;
            border-radius: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            cursor: pointer;
            transition: 0.4s ease;
            margin-top: 15px;
            font-size: 13px;
        }

        .btn-submit:hover {
            background: #ffffff;
            color: #000;
            box-shadow: 0 0 30px rgba(57, 255, 20, 0.4);
            transform: scale(1.02);
        }

        .msg-label {
            display: block;
            margin-top: 25px;
            font-size: 13px;
            font-weight: 600;
            letter-spacing: 0.5px;
            min-height: 20px;
        }

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="feedback-box">
            <h2>Give Feedback</h2>
            
            <div class="input-group">
                <span class="label-text">User Name</span>
                <asp:TextBox ID="txtName" runat="server" CssClass="input-field" Placeholder="Your Name"></asp:TextBox>
            </div>

            <div class="input-group">
                <span class="label-text">Message / Suggestion</span>
                <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="4" 
                    CssClass="input-field txt-msg" Placeholder="Describe your experience..."></asp:TextBox>
            </div>

            <asp:Button ID="btnSubmit" runat="server" Text="Submit Feedback" 
                CssClass="btn-submit" OnClick="btnSubmit_Click" />

            <asp:Label ID="lblMsg" runat="server" CssClass="msg-label"></asp:Label>
        </div>
    </form>
</body>
</html>