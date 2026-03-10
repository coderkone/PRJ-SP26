<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.User" %>
<%@ page import="Model.Doctor" %>
<%@ page import="java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nha Khoa Kim - Đội Ngũ Bác Sĩ</title>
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
        
        .doctors-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 30px;
            margin-top: 30px;
        }
        
        .doctor-card {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            border-radius: 12px;
            padding: 30px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            text-align: center;
        }
        
        .doctor-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.3);
        }
        
        .doctor-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 40px;
            color: white;
            margin: 0 auto 20px;
            font-weight: bold;
        }
        
        .doctor-name {
            color: #333;
            font-size: 20px;
            font-weight: 700;
            margin-bottom: 8px;
        }
        
        .doctor-specialization {
            color: #d32f2f;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 15px;
            display: block;
        }
        
        .doctor-description {
            color: #666;
            font-size: 13px;
            line-height: 1.6;
            margin-bottom: 20px;
        }
        
        .cta-button {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px 24px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s;
            border: none;
            cursor: pointer;
            display: inline-block;
            margin-top: 10px;
        }
        
        .cta-button:hover {
            transform: scale(1.05);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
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
            
            .doctors-grid {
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
            <h1>Đội Ngũ Bác Sĩ</h1>
            <p class="subtitle">
                Gặp gỡ những bác sĩ nha khoa chuyên nghiệp và tận tâm của chúng tôi<br>
                Họ sẵn sàng phục vụ bạn với những dịch vụ chăm sóc toàn diện
            </p>

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert"><%= request.getAttribute("error") %></div>
            <% } %>

            <%
                List<Doctor> doctors = (List<Doctor>) request.getAttribute("doctors");
                if (doctors != null && doctors.size() > 0) {
            %>
                <div class="doctors-grid">
                    <%
                        for (Doctor doctor : doctors) {
                            // Get first letter of doctor's name for avatar
                            String nameInitial = doctor.getName().substring(0, 1).toUpperCase();
                    %>
                        <div class="doctor-card">
                            <div class="doctor-avatar"><%= nameInitial %></div>
                            <div class="doctor-name"><%= doctor.getName() %></div>
                            <% if (doctor.getSpecialization() != null && !doctor.getSpecialization().isEmpty()) { %>
                                <span class="doctor-specialization"><%= doctor.getSpecialization() %></span>
                            <% } else { %>
                                <span class="doctor-specialization">Bác Sĩ Nha Khoa</span>
                            <% } %>
                            <div class="doctor-description">
                                Bác sĩ giàu kinh nghiệm, luôn chú tâm chăm sóc sức khỏe răng miệng của bạn với phương pháp hiện đại nhất.
                            </div>
                            <% if (user != null) { %>
                                <a href="<%= request.getContextPath() %>/appointment" class="cta-button">Đặt Lịch Khám</a>
                            <% } else { %>
                                <a href="<%= request.getContextPath() %>/login" class="cta-button">Đăng Nhập Để Đặt</a>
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
                    <h3>Không có bác sĩ nào</h3>
                    <p>Hiện tại không có bác sĩ được liệt kê. Vui lòng thử lại sau.</p>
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
