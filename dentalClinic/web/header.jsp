<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.User" %>
<%
    User user = (User) session.getAttribute("user");
%>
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
    
    /* Header & Navigation */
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
    
    .btn-book {
        background: #d32f2f;
        color: white;
        border: none;
        padding: 10px 20px;
        border-radius: 4px;
        cursor: pointer;
        font-weight: 600;
        text-decoration: none;
    }
    
    .btn-book:hover {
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

<!-- Header Navigation -->
<header>
    <nav>
        <div class="logo">Nha Khoa Kim</div>
        <ul class="nav-links">
            <li><a href="home.jsp">Trang Chủ</a></li>
            <li><a href="#services">Dịch Vụ</a></li>
            <li><a href="#doctors">Bác Sĩ</a></li>
            <li><a href="#about">Về Chúng Tôi</a></li>
        </ul>
        <div class="nav-actions">
            <a href="tel:1900699" class="btn-phone">☎ 1900 6899</a>
            <% if (user != null) { %>
                <div class="user-info">
                    <span>Xin chào, <%= user.getUsername() %></span>
                    <a href="logout" class="logout-btn">Đăng Xuất</a>
                </div>
            <% } else { %>
                <a href="login" class="btn-book">Đăng Nhập</a>
            <% } %>
        </div>
    </nav>
</header>
