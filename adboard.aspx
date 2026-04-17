 <%@ Page Language="C#" AutoEventWireup="true" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Control Center | Plant Analyzer Pro</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --bg-color: #030303;
            --box-bg: rgba(15, 15, 15, 0.8); 
            --neon-green: #39FF14;
            --text-white: #ffffff;
            --text-gray: #888888;
            --glow-color: rgba(57, 255, 20, 0.3);
            --card-border: #1a1a1a;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Inter', 'Segoe UI', sans-serif; }
        
        body { 
            background-color: var(--bg-color); 
            background-image: radial-gradient(circle at 50% 50%, #0a1505 0%, #030303 100%); 
            color: var(--text-white); 
            min-height: 100vh;
            overflow-x: hidden;
        }

        /* --- NAVIGATION BAR --- */
        nav {
            padding: 25px 60px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            backdrop-filter: blur(10px);
            border-bottom: 1px solid #111;
        }
        .brand { font-size: 1.5rem; font-weight: 800; color: var(--neon-green); letter-spacing: 3px; text-shadow: 0 0 10px var(--glow-color); }
        .admin-badge { 
            background: #111; padding: 8px 18px; border-radius: 30px; 
            border: 1px solid #222; font-size: 0.9rem; display: flex; align-items: center; gap: 10px;
        }
        .admin-badge i { color: var(--neon-green); }

        /* --- MAIN LAYOUT --- */
        .wrapper {
            max-width: 1300px;
            margin: 60px auto;
            padding: 0 40px;
            text-align: center;
        }

        .hero-text { margin-bottom: 60px; }
        .hero-text h1 { 
            font-size: 3.2rem; font-weight: 900; letter-spacing: 8px; margin-bottom: 10px;
            background: linear-gradient(to bottom, #fff 0%, #444 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .hero-text p { color: var(--neon-green); letter-spacing: 4px; font-size: 0.8rem; font-weight: 600; opacity: 0.8; }

        /* --- GRID DESIGN --- */
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr); 
            gap: 30px;
        }

        .menu-card {
            background: var(--box-bg);
            border: 1px solid var(--card-border);
            border-radius: 24px;
            padding: 50px 20px;
            text-decoration: none;
            color: white;
            position: relative;
            transition: all 0.5s cubic-bezier(0.23, 1, 0.32, 1);
            z-index: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .menu-card:hover {
            transform: translateY(-15px);
            border-color: var(--neon-green);
            background: rgba(57, 255, 20, 0.05);
            box-shadow: 0 20px 40px rgba(0,0,0,0.6), 0 0 20px var(--glow-color);
        }

        .menu-card i {
            font-size: 3.5rem; /* Slightly larger icons */
            margin-bottom: 25px;
            color: #fff;
            transition: 0.4s;
        }

        .menu-card:hover i {
            color: var(--neon-green);
            transform: scale(1.1);
            text-shadow: 0 0 15px var(--neon-green);
        }

        .menu-card h3 {
            font-size: 0.95rem;
            letter-spacing: 2px;
            text-transform: uppercase;
            font-weight: 700;
            color: var(--text-gray);
            transition: 0.4s;
        }

        .menu-card:hover h3 { color: #fff; }

        /* --- STATUS PULSE --- */
        .status-pulse {
            width: 8px; height: 8px; background: var(--neon-green);
            border-radius: 50%; display: inline-block; margin-right: 5px;
            box-shadow: 0 0 8px var(--neon-green);
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% { transform: scale(1); opacity: 1; }
            50% { transform: scale(1.5); opacity: 0.5; }
            100% { transform: scale(1); opacity: 1; }
        }

        /* Terminate / Logout specific hover */
        .logout-card:hover {
            border-color: #ff3333;
            box-shadow: 0 10px 30px rgba(255, 51, 51, 0.3);
        }
        .logout-card:hover i, .logout-card:hover h3 { color: #ff3333; text-shadow: 0 0 15px #ff3333; }

        /* Responsive */
        @media (max-width: 1100px) { .menu-grid { grid-template-columns: repeat(2, 1fr); } }
        @media (max-width: 600px) { .menu-grid { grid-template-columns: 1fr; } .hero-text h1 { font-size: 2rem; } }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav>
            <div class="brand">PLANT ANALYZER</div>
            <div class="admin-badge">
                <span class="status-pulse"></span> SYSTEM ONLINE | ADMIN <i class="fas fa-shield-alt"></i>
            </div>
        </nav>

        <div class="wrapper">
            <div class="hero-text">
                <h1>CONTROL CENTER</h1>
                <p>CENTRALIZED MANAGEMENT INTERFACE</p>
            </div>

            <div class="menu-grid">
                <a href="overview.aspx" class="menu-card">
                    <i class="fas fa-th-large"></i>
                    <h3>Overview</h3>
                </a>

                <a href="base.aspx" class="menu-card">
                    <i class="fas fa-users-gear"></i>
                    <h3>User Base</h3>
                </a>

                <a href="specimens.aspx" class="menu-card">
                    <i class="fas fa-seedling"></i>
                    <h3>Specimens</h3>
                </a>

                <a href="disease.aspx" class="menu-card">
                    <i class="fas fa-virus-covid"></i>
                    <h3>Disease Management</h3>
                </a>

                <a href="scanhistory.aspx" class="menu-card">
                    <i class="fas fa-chart-pie"></i>
                    <h3>Scan History</h3>
                </a>

                <a href="fe.aspx" class="menu-card">
                    <i class="fas fa-comment-dots"></i>
                    <h3>Feedback</h3>
                </a>

                <a href="proorder.aspx" class="menu-card">
                    <i class="fas fa-user-lock"></i>
                    <h3>OrderList</h3>
                </a>

                <a href="logout.aspx" class="menu-card logout-card">
                    <i class="fas fa-power-off"></i>
                    <h3>Terminate</h3>
                </a>
            </div>
        </div>
    </form>
</body>
</html>