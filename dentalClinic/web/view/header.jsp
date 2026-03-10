<%-- 
    Document   : header
    Created on : Mar 9, 2026, 5:27:30 PM
    Author     : VIVOBOOK
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.User" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <style>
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
        }
    </style>
</head>
<body>
<header>
    <nav>
        <div class="logo">Nha Khoa TEAM4</div>
        <ul class="nav-links">
            <li><a href="<%= request.getContextPath() %>/home">Trang Chủ</a></li>
            <li><a href="<%= request.getContextPath() %>/services">Dịch Vụ</a></li>
            <li><a href="<%= request.getContextPath() %>/doctors">Bác Sĩ</a></li>
            <li><a href="#about">Về Chúng Tôi</a></li>
        </ul>
        <div class="nav-actions">
            <a href="tel:1900699" class="btn-phone">☎ 1900 6899</a>
            <% if (session.getAttribute("user") != null) { %>
                <div class="user-info">
                    <span>Xin chào, <%= ((Model.User) session.getAttribute("user")).getUsername() %></span>
                    <a href="<%= request.getContextPath() %>/logout" class="logout-btn">Đăng Xuất</a>
                </div>
            <% } else { %>
                <a href="<%= request.getContextPath() %>/login" class="btn-appointment">Đăng Nhập</a>
            <% } %>
        </div>
    </nav>
</header>
</body>
</html>
