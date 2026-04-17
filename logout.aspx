<%@ Page Language="C#" AutoEventWireup="true" %>

<!DOCTYPE html>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        // 1. Session-ah moththama clear pannirum
        Session.Abandon();
        Session.Clear();
        
        // 2. Cookie ethavathu iruntha athaiyum expire panna vaikalam (Optional)
        if (Request.Cookies["ASP.NET_SessionId"] != null)
        {
            Response.Cookies["ASP.NET_SessionId"].Value = string.Empty;
            Response.Cookies["ASP.NET_SessionId"].Expires = DateTime.Now.AddMonths(-20);
        }

        // Home page-ku 3 seconds-la redirect panna header add pannuvom
        Response.AddHeader("REFRESH", "3;URL=Home.aspx");
    }
</script>

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Terminating Session | Plant Analyzer</title>
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@600&family=Poppins:wght@300;400&display=swap" rel="stylesheet" />
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        
        body { 
            background-color: #000; 
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            overflow: hidden;
        }

        .logout-container {
            text-align: center;
            padding: 50px;
            border-radius: 20px;
            border: 1px solid rgba(0, 255, 0, 0.3);
            background: rgba(10, 10, 10, 0.9);
            box-shadow: 0 0 30px rgba(0, 255, 0, 0.1);
        }

        .icon-box {
            font-size: 50px;
            color: #00ff00;
            margin-bottom: 20px;
            text-shadow: 0 0 15px #00ff00;
        }

        h2 {
            font-family: 'Orbitron', sans-serif;
            color: #fff;
            letter-spacing: 2px;
            margin-bottom: 15px;
        }

        p {
            color: #00ff00;
            font-size: 14px;
            letter-spacing: 1px;
        }

        /* Loading Dots Animation */
        .dots::after {
            content: '.';
            animation: loading 1.5s infinite;
        }

        @keyframes loading {
            0% { content: '.'; }
            33% { content: '..'; }
            66% { content: '...'; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="logout-container">
            <div class="icon-box">🔒</div>
            <h2>LOGOUT SUCCESSFUL</h2>
            <p>Session terminated securely.</p>
            <p style="margin-top: 20px; color: #888; font-size: 12px;">
                Redirecting to Home <span class="dots"></span>
            </p>
        </div>
    </form>
</body>
</html>