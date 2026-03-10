<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.User" %>
<%
    User user = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nha Khoa Kim - Trang Chủ</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        header {
            background: white;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            padding: 0 30px;
            position: sticky;
            top: 0;
            z-index: 100;
        }
        
        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            max-width: 1200px;
            margin: 0 auto;
            height: 70px;
        }
        
        .logo {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 24px;
            font-weight: bold;
            color: #0066cc;
        }
        
        .logo::before {
            content: "🦷";
            font-size: 28px;
        }
        
        .nav-links {
            display: flex;
            gap: 30px;
            list-style: none;
        }
        
        .nav-links a {
            text-decoration: none;
            color: #333;
            font-weight: 500;
            transition: color 0.3s;
        }
        
        .nav-links a:hover {
            color: #0066cc;
        }
        
        .nav-actions {
            display: flex;
            gap: 15px;
            align-items: center;
        }
        
        .btn-phone {
            background: #d32f2f;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 600;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .btn-phone:hover {
            background: #b71c1c;
        }
        
        .btn-appointment {
            background: #d32f2f;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 600;
            text-decoration: none;
            font-size: 14px;
        }
        
        .btn-appointment:hover {
            background: #b71c1c;
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 0 15px;
            border-left: 1px solid #ddd;
        }
        
        .logout-btn {
            background: #d32f2f;
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            font-size: 14px;
        }
        
        .logout-btn:hover {
            background: #b71c1c;
        }
        
        main {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
        }
        
        .container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            max-width: 600px;
            width: 100%;
            padding: 50px;
            text-align: center;
        }
        
        h1 {
            color: #333;
            margin-bottom: 20px;
            font-size: 36px;
        }
        
        p {
            color: #666;
            margin-bottom: 30px;
            font-size: 16px;
            line-height: 1.6;
        }
        
        .cta-button {
            display: inline-block;
            background: #d32f2f;
            color: white;
            padding: 15px 40px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 16px;
            font-weight: 600;
            transition: background 0.3s;
            margin-top: 20px;
        }
        
        .cta-button:hover {
            background: #b71c1c;
        }
        
        footer {
            background: rgba(255, 255, 255, 0.1);
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: auto;
        }
        
        @media (max-width: 600px) {
            nav {
                flex-direction: column;
                height: auto;
                padding: 15px 0;
            }
            
            .nav-links {
                flex-direction: column;
                gap: 10px;
                width: 100%;
                text-align: center;
            }
            
            .container {
                padding: 30px 20px;
            }
            
            h1 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header>
        <nav>
            <div class="logo">Nha Khoa Kim</div>
            <ul class="nav-links">
                <li><a href="<%= request.getContextPath() %>/home">Trang Chủ</a></li>
                <li><a href="#services">Dịch Vụ</a></li>
                <li><a href="#doctors">Bác Sĩ</a></li>
                <li><a href="#about">Về Chúng Tôi</a></li>
            </ul>
            <div class="nav-actions">
                <a href="tel:1900699" class="btn-phone">☎ 1900 6899</a>
                <% if (user != null) { %>
                    <div class="user-info">
                        <span>Xin chào, <%= user.getUsername() %></span>
                        <a href="<%= request.getContextPath() %>/logout" class="logout-btn">Đăng Xuất</a>
                    </div>
                <% } else { %>
                    <a href="<%= request.getContextPath() %>/login" class="btn-appointment">Đăng Nhập</a>
                <% } %>
            </div>
        </nav>
    </header>

    <!-- Main Content -->
    <main>
        <div class="container">
            <h1>Chào Mừng Đến Nha Khoa Kim</h1>
            <p>
                Chúng tôi cung cấp dịch vụ điều trị nha khoa tốt nhất với đội ngũ bác sĩ chuyên nghiệp 
                và trang thiết bị hiện đại. Hãy đặt lịch hẹn để khám và điều trị với chúng tôi.
            </p>
            <% if (user != null) { %>
                <a href="<%= request.getContextPath() %>/appointment" class="cta-button">Đặt Lịch Hẹn</a>
            <% } else { %>
                <p style="color: #666; font-size: 14px; margin-top: 20px;">
                    Vui lòng <a href="<%= request.getContextPath() %>/login" style="color: #0066cc; text-decoration: none;">đăng nhập</a> 
                    để đặt lịch hẹn.
                </p>
                <a href="<%= request.getContextPath() %>/login" class="cta-button">Đăng Nhập Để Đặt Lịch</a>
            <% } %>
        </div>
    </main>

    <!-- Footer -->
    <footer>
        <p>&copy; 2026 Nha Khoa Kim. Tất cả quyền được bảo lưu.</p>
    </footer>
</body>
</html>
