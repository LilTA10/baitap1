<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="lab01.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Quản lý nhân viên</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px;
            background:
                radial-gradient(circle at top left, rgba(56, 189, 248, 0.22), transparent 45%),
                radial-gradient(circle at bottom right, rgba(99, 102, 241, 0.18), transparent 45%),
                linear-gradient(135deg, #f0f9ff 0%, #eef2ff 50%, #f8fafc 100%);
            color: #0f172a;
        }

        #form1 {
            width: 100%;
            max-width: 640px;
        }

        .dashboard-box {
            background: rgba(255, 255, 255, 0.94);
            border: 1px solid #cbd5e1;
            border-radius: 18px;
            padding: 40px 36px;
            text-align: center;
            box-shadow: 0 20px 45px rgba(15, 23, 42, 0.08);
        }

        h1 {
            display: inline-block;
            font-size: 13px;
            font-weight: 700;
            letter-spacing: 2px;
            text-transform: uppercase;
            color: #0284c7;
            background: #e0f2fe;
            padding: 6px 14px;
            border-radius: 999px;
            margin-bottom: 14px;
        }

        h2 {
            font-size: 30px;
            font-weight: 800;
            color: #1e293b;
            margin-bottom: 28px;
            background: linear-gradient(90deg, #0284c7, #4f46e5);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .menu {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 16px;
        }

        .menu a {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 210px;
            padding: 14px 24px;
            font-size: 15px;
            font-weight: 600;
            color: #ffffff;
            text-decoration: none;
            border-radius: 12px;
            transition: transform 0.2s ease, box-shadow 0.2s ease, filter 0.2s ease;
        }

        #hlNhanVien {
            background: linear-gradient(135deg, #0ea5e9 0%, #2563eb 100%);
            box-shadow: 0 10px 20px rgba(37, 99, 235, 0.25);
        }

        #hlPhongBan {
            background: linear-gradient(135deg, #10b981 0%, #0d9488 100%);
            box-shadow: 0 10px 20px rgba(13, 148, 136, 0.24);
        }

        .menu a:hover {
            transform: translateY(-3px);
            filter: brightness(1.05);
            box-shadow: 0 14px 26px rgba(15, 23, 42, 0.16);
        }

        .menu a:active {
            transform: translateY(-1px);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="dashboard-box">
            <h1>TRANG CHỦ</h1>
            <h2>QUẢN LÝ NHÂN VIÊN</h2>
            <div class="menu">
                <asp:HyperLink ID="hlNhanVien" runat="server" NavigateUrl="~/qlNhanVien.aspx">Quản lý nhân viên</asp:HyperLink>
                <asp:HyperLink ID="hlPhongBan" runat="server" NavigateUrl="~/QLPhongBan2.aspx">Quản lý phòng ban</asp:HyperLink>
            </div>
        </div>
    </form>
</body>
</html>
