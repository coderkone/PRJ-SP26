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
    <!-- Include Header -->
    <%@ include file="/view/header.jsp" %>

    <!-- Main Content -->
    <main>
        <div class="container">
            <h1>Chào Mừng Đến Nha Khoa TEAM$</h1>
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
