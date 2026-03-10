<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.User" %>

<header style="background: white; box-shadow: 0 2px 10px rgba(0,0,0,0.1); padding: 0 30px; position: sticky; top: 0; z-index: 100;">
    <nav style="display: flex; justify-content: space-between; align-items: center; max-width: 1200px; margin: 0 auto; height: 70px;">
        <div class="logo" style="display: flex; align-items: center; gap: 10px; font-size: 24px; font-weight: bold;">
            🦷 Nha Khoa Kim
        </div>
        <ul class="nav-links" style="display: flex; list-style: none; gap: 30px; margin: 0;">
            <li><a href="<%= request.getContextPath() %>/home" style="text-decoration: none; color: #333; font-weight: 500;">Trang Chủ</a></li>
            <li><a href="#services" style="text-decoration: none; color: #333; font-weight: 500;">Dịch Vụ</a></li>
            <li><a href="#doctors" style="text-decoration: none; color: #333; font-weight: 500;">Bác Sĩ</a></li>
            <li><a href="#about" style="text-decoration: none; color: #333; font-weight: 500;">Về Chúng Tôi</a></li>
        </ul>
        <div class="nav-actions" style="display: flex; align-items: center; gap: 20px;">
            <a href="tel:1900699" class="btn-phone" style="text-decoration: none; color: #d32f2f; font-weight: bold; font-size: 14px;">☎ 1900 6899</a>
            <%
                User headerUser = (User) session.getAttribute("user");
            %>
            <% if (headerUser != null) { %>
                <div class="user-info" style="display: flex; align-items: center; gap: 15px; padding: 10px 15px; background: #f5f5f5; border-radius: 20px;">
                    <span style="color: #333; font-weight: 500;">Xin chào, <%= headerUser.getUsername() %></span>
                    <a href="<%= request.getContextPath() %>/logout" class="logout-btn" style="text-decoration: none; color: #d32f2f; font-weight: 600; font-size: 14px;">Đăng Xuất</a>
                </div>
            <% } else { %>
                <a href="<%= request.getContextPath() %>/login" class="btn-appointment" style="text-decoration: none; background: #d32f2f; color: white; padding: 10px 20px; border-radius: 20px; font-weight: 600; font-size: 14px;">Đăng Nhập</a>
            <% } %>
        </div>
    </nav>
</header>
