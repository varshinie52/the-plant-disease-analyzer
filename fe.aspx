 <%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<!DOCTYPE html>
<script runat="server">
    // Connection string for your plantDB
    string connStr = @"Data Source=.\SQLEXPRESS;Initial Catalog=plantDB;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindFeedbackData();
        }
    }

    private void BindFeedbackData()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            // SSMS-la irukkura column names: Id, Name, Message, DateSubmitted
            string query = "SELECT Id, Name, Message, DateSubmitted FROM Feedback ORDER BY DateSubmitted DESC";
            SqlCommand cmd = new SqlCommand(query, con);
            
            try {
                con.Open();
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);

                gvFeedback.DataSource = dt;
                gvFeedback.DataBind();
            }
            catch (Exception ex) {
                lblError.Text = "Database Access Error: " + ex.Message;
                lblError.Visible = true;
            }
        }
    }
</script>

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Customer Feedback | Admin Portal</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&display=swap" rel="stylesheet" />
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Outfit', sans-serif; }
        
        body { 
            background-color: #050a05; 
            color: #ffffff; 
            padding: 40px;
            background-image: radial-gradient(circle at center, #0a1a0a 0%, #000000 100%);
            min-height: 100vh;
        }

        .container { max-width: 1000px; margin: auto; animation: slideIn 0.6s ease-out; }
        
        @keyframes slideIn {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .header { 
            display: flex; 
            justify-content: space-between; 
            align-items: center; 
            margin-bottom: 40px;
            padding-bottom: 15px;
            border-bottom: 1px solid rgba(0, 255, 0, 0.2);
        }

        h2 { 
            color: #00ff00; 
            text-transform: uppercase;
            letter-spacing: 3px;
            text-shadow: 0 0 10px rgba(0, 255, 0, 0.4);
        }

        .card-panel {
            background: rgba(0, 255, 0, 0.03);
            backdrop-filter: blur(12px);
            border-radius: 20px;
            padding: 30px;
            border: 1px solid rgba(0, 255, 0, 0.15);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.5);
        }

        /* GridView Neon Styling */
        .feedback-grid { width: 100%; border-collapse: collapse; }
        
        .feedback-grid th { 
            background: rgba(0, 255, 0, 0.1); 
            color: #00ff00; 
            padding: 15px; 
            text-align: left; 
            border-bottom: 2px solid #00ff00;
            font-size: 13px;
            letter-spacing: 1px;
        }

        .feedback-grid td { 
            padding: 15px; 
            border-bottom: 1px solid rgba(0, 255, 0, 0.05);
            color: #e0e0e0;
            font-size: 14px;
        }

        .feedback-grid tr:hover { 
            background: rgba(0, 255, 0, 0.07);
            transition: 0.3s ease;
        }

        /* Message Column wrapping */
        .feedback-grid td:nth-child(3) { 
            max-width: 400px; 
            line-height: 1.5; 
            color: #00ff00;
        }

        .btn-hub {
            text-decoration: none; 
            color: #000; 
            background: #00ff00;
            padding: 10px 20px; 
            border-radius: 8px; 
            font-weight: 700; 
            font-size: 12px;
            transition: 0.3s;
            box-shadow: 0 0 15px rgba(0, 255, 0, 0.3);
        }

        .btn-hub:hover { 
            background: #ffffff; 
            box-shadow: 0 0 25px rgba(0, 255, 0, 0.6);
            transform: scale(1.05);
        }

        .error-lbl { color: #ff3333; margin-bottom: 20px; display: block; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>💬 User Feedback</h2>
                <a href="adboard.aspx" class="btn-hub">Admin Hub</a>
            </div>

            <asp:Label ID="lblError" runat="server" CssClass="error-lbl" Visible="false"></asp:Label>

            <div class="card-panel">
                <asp:GridView ID="gvFeedback" runat="server" AutoGenerateColumns="False" CssClass="feedback-grid" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="Id" HeaderText="ID" ItemStyle-Width="50px" />
                        <asp:BoundField DataField="Name" HeaderText="User Name" ItemStyle-Width="150px" />
                        <asp:BoundField DataField="Message" HeaderText="Feedback Message" />
                        <asp:BoundField DataField="DateSubmitted" HeaderText="Submitted On" DataFormatString="{0:dd MMM yyyy HH:mm}" ItemStyle-Width="200px" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>