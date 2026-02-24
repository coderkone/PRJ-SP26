<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Đặt Lịch Thành Công</title>
    <style>
        * { margin: 0; padding: 0; }
        body {
            background: linear-gradient(135deg, #2d2054 0%, #1a0f2e 100%);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
        }
        .container {
            text-align: center;
            background: #fff;
            padding: 40px;
            border-radius: 15px;
            max-width: 500px;
        }
        .logo { color: #2d2054; font-size: 32px; font-weight: bold; margin-bottom: 20px; }
        .success-box {
            background: #d4edda;
            border: 2px solid #155724;
            color: #155724;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        h2 { margin-bottom: 10px; }
        p { margin: 10px 0; }
        .links {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
        }
        a {
            background: #2d2054;
            color: #fff;
            padding: 12px 20px;
            text-decoration: none;
            border-radius: 20px;
            display: inline-block;
            transition: 0.3s;
        }
        a:hover { background: #1a0f2e; }
    </style>
</head>
<body>

<div class="container">
    <div class="logo">Vinalign</div>
    
    <div class="success-box">
        <h2>✅ Đặt Lịch Thành Công!</h2>
        <p>Lịch khám của bạn đã được xác nhận.</p>
        <p>Vui lòng đến đúng giờ.</p>
    </div>
    
    <div class="links">
        <a href="/dentalClinic/appointment">Đặt Lịch Mới</a>
        <a href="/dentalClinic/">Trang Chủ</a>
    </div>
</div>

</body>
</html>
