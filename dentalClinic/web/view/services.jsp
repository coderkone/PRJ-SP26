<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.User" %>
<%@ page import="Model.Service" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nha Khoa Kim - Dịch Vụ</title>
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
            padding: 60px 20px;
        }
        
        .container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            max-width: 1100px;
            width: 100%;
            padding: 50px;
        }
        
        h1 {
            color: #333;
            text-align: center;
            margin-bottom: 15px;
            font-size: 36px;
        }
        
        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 40px;
            font-size: 16px;
            line-height: 1.6;
        }
        
        .alert {
            background: #ffebee;
            border: 1px solid #ef5350;
            color: #c62828;
            padding: 15px;
            border-radius: 4px;
            margin-bottom: 20px;
            text-align: center;
            font-weight: 500;
        }
        
        .services-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 30px;
            margin-top: 30px;
        }
        
        .service-card {
            background: white;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            padding: 25px;
            transition: all 0.3s ease;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        
        .service-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.2);
            border-color: #667eea;
        }
        
        .service-card h3 {
            color: #333;
            margin-bottom: 12px;
            font-size: 20px;
            font-weight: 600;
        }
        
        .service-description {
            color: #666;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 15px;
            min-height: 60px;
        }
        
        .service-price {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 15px;
            border-top: 1px solid #eee;
        }
        
        .price-label {
            color: #666;
            font-size: 13px;
            font-weight: 500;
        }
        
        .price-amount {
            color: #d32f2f;
            font-size: 22px;
            font-weight: 700;
        }
        
        .cta-button {
            background: #d32f2f;
            color: white;
            padding: 10px 20px;
            border-radius: 4px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
            transition: background 0.3s;
            border: none;
            cursor: pointer;
            display: inline-block;
            margin-top: 15px;
            width: 100%;
            text-align: center;
        }
        
        .cta-button:hover {
            background: #b71c1c;
        }
        
        .empty-state {
            text-align: center;
            padding: 40px;
            color: #666;
        }
        
        .empty-state h3 {
            color: #999;
            margin-bottom: 10px;
        }
        
        footer {
            background: rgba(255, 255, 255, 0.1);
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: auto;
        }
        
        @media (max-width: 768px) {
            main {
                padding: 40px 15px;
            }
            
            .container {
                padding: 30px 20px;
            }
            
            h1 {
                font-size: 28px;
            }
            
            .services-grid {
                grid-template-columns: 1fr;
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
            <h1>Dịch Vụ Nha Khoa</h1>
            <p class="subtitle">
                Tất cả các dịch vụ chăm sóc răng hàng đầu được cung cấp bởi đội ngũ bác sĩ chuyên nghiệp
            </p>

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert"><%= request.getAttribute("error") %></div>
            <% } %>

            <%
                List<Service> services = (List<Service>) request.getAttribute("services");
                if (services != null && services.size() > 0) {
            %>
                <div class="services-grid">
                    <%
                        for (Service service : services) {
                    %>
                        <div class="service-card">
                            <h3><%= service.getName() %></h3>
                            <div class="service-description">
                                <%
                                    String description = service.getDescription();
                                    if (description != null && !description.isEmpty()) {
                                %>
                                    <%= description %>
                                <%
                                    } else {
                                %>
                                    <em style="color: #999;">Dịch vụ chuyên nghiệp được cung cấp bởi bác sĩ nha khoa có kinh nghiệm</em>
                                <%
                                    }
                                %>
                            </div>
                            <div class="service-price">
                                <span class="price-label">Giá:</span>
                                <span class="price-amount"><%= String.format("%,d", service.getPrice().longValue()) %>đ</span>
                            </div>
                            <% if (user != null) { %>
                                <a href="<%= request.getContextPath() %>/appointment" class="cta-button">Đặt Lịch Khám</a>
                            <% } else { %>
                                <a href="<%= request.getContextPath() %>/login" class="cta-button">Đăng Nhập Để Đặt Lịch</a>
                            <% } %>
                        </div>
                    <%
                        }
                    %>
                </div>
            <%
                } else {
            %>
                <div class="empty-state">
                    <h3>Không có dịch vụ nào</h3>
                    <p>Hiện tại không có dịch vụ được cung cấp. Vui lòng thử lại sau.</p>
                </div>
            <%
                }
            %>
        </div>
    </main>

    <!-- Footer -->
    <footer>
        <p>&copy; 2026 Nha Khoa Kim. Tất cả quyền được bảo lưu.</p>
    </footer>
</body>
</html>
