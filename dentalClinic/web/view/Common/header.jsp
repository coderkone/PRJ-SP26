<%-- 
    Document   : header
    Created on : Mar 9, 2026, 5:27:30 PM
    Author     : VIVOBOOK
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
     <header>
        <nav>
            <div class="logo">Nha Khoa Team4</div>
            <ul class="nav-links">
                <li><a href="home.jsp">Trang Chủ</a></li>
                <li><a href="#services">Dịch Vụ</a></li>
                <li><a href="#doctors">Bác Sĩ</a></li>
                <li><a href="#about">Về Chúng Tôi</a></li>
            </ul>
            <div class="nav-actions">
                <a href="tel:1900 88888" class="btn-phone">☎ 1900 88888</a>
                <% if (user != null) { %>
                    <div class="user-info">
                        <span>Xin chào, <%= user.getUsername() %></span>
                        <a href="${pageContext.request.contextPath}/logout" class="logout-btn">Đăng Xuất</a>
                    </div>
                <% } else { %>
                    <a href="<%= request.getContextPath() %>/login" class="btn-book">Đăng Nhập</a>
                <% } %>
            </div>
        </nav>
    </header>
   
</html>
