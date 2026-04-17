 <%@ Page Language="C#" AutoEventWireup="true" %>
<%@ Import Namespace="System.Data" %>
<%@ Import Namespace="System.Data.SqlClient" %>

<!DOCTYPE html>
<script runat="server">
    string connStr = @"Data Source=.\SQLEXPRESS;Initial Catalog=plantDB;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindOrderData();
        }
    }

    private void BindOrderData()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT OrderID, ProductName, Price, CustomerName, DeliveryAddress, PhoneNumber, OrderDate, PaymentMethod FROM ProductOrders ORDER BY OrderDate DESC";
            SqlCommand cmd = new SqlCommand(query, con);
            
            try {
                con.Open();
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                sda.Fill(dt);

                gvOrders.DataSource = dt;
                gvOrders.DataBind();
            }
            catch (Exception ex) {
                lblError.Text = "System Error: " + ex.Message;
            }
        }
    }
</script>

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Order Management | Plant Health</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600&display=swap" rel="stylesheet" />
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Outfit', sans-serif; }
        
        body { 
            background-color: #050a05; /* Dark Greenish Black */
            color: #e0e0e0; 
            padding: 40px;
            background-image: radial-gradient(circle at 50% 50%, #0a1a0a 0%, #050505 100%);
        }

        .container { max-width: 1200px; margin: auto; animation: fadeIn 0.8s ease; }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .header { 
            display: flex; 
            justify-content: space-between; 
            align-items: center; 
            margin-bottom: 40px; 
            border-bottom: 1px solid rgba(0, 255, 0, 0.1);
            padding-bottom: 20px;
        }

        h2 { 
            color: #00ff00; 
            letter-spacing: 2px; 
            text-transform: uppercase;
            text-shadow: 0 0 15px rgba(0, 255, 0, 0.5);
        }

        .grid-container {
            background: rgba(0, 20, 0, 0.6);
            backdrop-filter: blur(15px);
            border-radius: 25px;
            padding: 25px;
            border: 1px solid rgba(0, 255, 0, 0.2);
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.8);
            overflow-x: auto;
        }

        /* Modern GridView Styling */
        .my-grid { width: 100%; border-collapse: collapse; color: #ddd; }
        
        .my-grid th { 
            background: rgba(0, 255, 0, 0.1); 
            color: #00ff00; 
            padding: 18px; 
            text-align: left; 
            text-transform: uppercase;
            font-size: 12px;
            letter-spacing: 1px;
            border-bottom: 2px solid rgba(0, 255, 0, 0.3);
        }

        .my-grid td { 
            padding: 15px 18px; 
            border-bottom: 1px solid rgba(0, 255, 0, 0.05);
            font-size: 14px;
        }

        .my-grid tr:hover { 
            background: rgba(0, 255, 0, 0.05);
            transition: 0.3s;
        }

        /* Price column specific color */
        .my-grid td:nth-child(3) { color: #00ff00; font-weight: 600; }

        .btn-back {
            text-decoration: none; 
            color: #000; 
            background: #00ff00;
            padding: 12px 25px; 
            border-radius: 12px; 
            font-weight: 700; 
            text-transform: uppercase;
            font-size: 12px;
            transition: 0.4s;
            box-shadow: 0 0 20px rgba(0, 255, 0, 0.2);
        }

        .btn-back:hover { 
            background: #008000; 
            color: #fff;
            box-shadow: 0 0 30px rgba(0, 255, 0, 0.5);
            transform: scale(1.05);
        }
        
        .error { 
            color: #ff3333; 
            background: rgba(255, 0, 0, 0.1);
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 20px; 
            display: block; 
            border: 1px solid #ff3333;
        }

        /* Custom Scrollbar for Green Theme */
        ::-webkit-scrollbar { width: 8px; }
        ::-webkit-scrollbar-track { background: #050a05; }
        ::-webkit-scrollbar-thumb { background: #00ff00; border-radius: 10px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h2>🌿 Product Order List</h2>
                <a href="adboard.aspx" class="btn-back">Return to Hub</a>
            </div>

            <asp:Label ID="lblError" runat="server" CssClass="error" Visible="false"></asp:Label>

            <div class="grid-container">
                <asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="False" CssClass="my-grid" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                        <asp:BoundField DataField="ProductName" HeaderText="Plant Product" />
                        <asp:BoundField DataField="Price" HeaderText="Amount" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="CustomerName" HeaderText="Customer" />
                        <asp:BoundField DataField="PhoneNumber" HeaderText="Contact" />
                        <asp:BoundField DataField="DeliveryAddress" HeaderText="Location" />
                        <asp:BoundField DataField="OrderDate" HeaderText="Timestamp" DataFormatString="{0:dd MMM yyyy HH:mm}" />
                        <asp:BoundField DataField="PaymentMethod" HeaderText="Payment Status" NullDisplayText="Pending" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>