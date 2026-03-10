<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.User" %>
<%@ page import="Model.Doctor" %>
<%@ page import="Model.Room" %>
<%@ page import="Model.Service" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">  
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nha Khoa Kim - Tạo Lịch Hẹn</title>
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
        
        /* Main Content */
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
            max-width: 700px;
            width: 100%;
            padding: 50px;
            overflow: auto;
        }
        
        .section-title {
            text-align: center;
            color: #333;
            margin-bottom: 10px;
            font-size: 32px;
            font-weight: 700;
        }
        
        .section-subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
            font-size: 14px;
            line-height: 1.6;
        }
        
        .alert {
            background: #ffebee;
            border: 1px solid #ef5350;
            color: #c62828;
            padding: 12px 15px;
            border-radius: 4px;
            margin-bottom: 20px;
            text-align: center;
            font-weight: 500;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .radio-group {
            display: flex;
            gap: 30px;
            margin-bottom: 25px;
            justify-content: center;
        }
        
        .radio-option {
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .radio-option input[type="radio"] {
            width: 18px;
            height: 18px;
            cursor: pointer;
        }
        
        .radio-option label {
            cursor: pointer;
            color: #333;
            font-weight: 500;
        }
        
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        
        .form-row.full {
            grid-template-columns: 1fr;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 500;
            font-size: 14px;
        }
        
        input[type="text"],
        input[type="email"],
        input[type="tel"],
        input[type="date"],
        input[type="time"],
        select,
        textarea {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
            font-family: inherit;
            transition: border-color 0.3s;
        }
        
        input[type="text"]:focus,
        input[type="email"]:focus,
        input[type="tel"]:focus,
        input[type="date"]:focus,
        input[type="time"]:focus,
        select:focus,
        textarea:focus {
            outline: none;
            border-color: #0066cc;
            box-shadow: 0 0 0 3px rgba(0, 102, 204, 0.1);
        }
        
        textarea {
            resize: vertical;
            min-height: 100px;
        }
        
        .captcha-container {
            display: flex;
            align-items: center;
            gap: 15px;
            margin: 25px 0;
            padding: 15px;
            background: #f5f5f5;
            border-radius: 4px;
        }
        
        .captcha-checkbox {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .captcha-checkbox input[type="checkbox"] {
            width: 20px;
            height: 20px;
            cursor: pointer;
        }
        
        .captcha-text {
            font-size: 12px;
            color: #666;
        }
        
        .captcha-logo {
            margin-left: auto;
            text-align: right;
        }
        
        .captcha-logo small {
            color: #999;
            font-size: 11px;
        }
        
        .submit-btn {
            width: 100%;
            padding: 14px;
            background: #d32f2f;
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.3s;
            margin-top: 20px;
        }
        
        .submit-btn:hover {
            background: #b71c1c;
        }
        
        .submit-btn:active {
            transform: translateY(1px);
        }
        
        .error-message {
            color: #d32f2f;
            font-size: 13px;
            margin-top: 5px;
        }
        
        .success-message {
            color: #388e3c;
            font-size: 13px;
            margin-top: 5px;
        }
        
        /* Footer */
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
            
            .form-row {
                grid-template-columns: 1fr;
            }
            
            .container {
                padding: 30px 20px;
            }
            
            .section-title {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
    <!-- Include Header -->
    <%@ include file="/header.jsp" %>

    <!-- Main Content -->
    <main>
        <div class="container">
            <div class="section-title">ĐẶT LỊCH HẸN</div>
            <div class="section-subtitle">
                Vui lòng để lại thông tin, nhu cầu của quý khách.<br>
               
            </div>

            <% if (request.getAttribute("error") != null) { %>
                <div class="alert"><%= request.getAttribute("error") %></div>
            <% } %>
            
            <% if (request.getAttribute("success") != null) { %>
                <div class="alert" style="background: #e8f5e9; border-color: #4caf50; color: #2e7d32;">
                    <%= request.getAttribute("success") %>
                </div>
            <% } %>

            <form action="<%= request.getContextPath() %>/appointment" method="POST">
                <!-- Gender Selection -->
                <div class="radio-group">
                    <div class="radio-option">
                        <input type="radio" id="male" name="gender" value="male" checked>
                        <label for="male">Anh</label>
                    </div>
                    <div class="radio-option">
                        <input type="radio" id="female" name="gender" value="female">
                        <label for="female">Chị</label>
                    </div>
                </div>

                <!-- Form Fields -->
                <div class="form-row">
                    <div class="form-group">
                        <label for="patientName">Họ và Tên</label>
                        <input type="text" id="patientName" name="patientName" required placeholder="Nhập họ và tên">
                    </div>
                    <div class="form-group">
                        <label for="phone">Số Điện Thoại</label>
                        <input type="tel" id="phone" name="phone" required placeholder="Nhập số điện thoại" pattern="[0-9+\-\s]{10,}">
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="email">Email</label>
                        <input type="email" id="email" name="email" placeholder="Nhập email (không bắt buộc)">
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="dentistId">Bác Sĩ</label>
                        <select id="dentistId" name="dentistId" required>
                            <option value="">-- Chọn bác sĩ --</option>
                            <%
                                List<Doctor> doctors = (List<Doctor>) request.getAttribute("doctors");
                                if (doctors != null && doctors.size() > 0) {
                                    for (Doctor doctor : doctors) {
                            %>
                            <option value="<%= doctor.getId() %>"><%= doctor.getName() %></option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="roomId">Phòng</label>
                        <select id="roomId" name="roomId" required>
                            <option value="">-- Chọn phòng --</option>
                            <%
                                List<Room> rooms = (List<Room>) request.getAttribute("rooms");
                                if (rooms != null && rooms.size() > 0) {
                                    for (Room room : rooms) {
                            %>
                            <option value="<%= room.getRoomId() %>"><%= room.getRoomNumber() %> (<%= room.getRoomType() %>)</option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="serviceId">Dịch Vụ</label>
                        <select id="serviceId" name="serviceId" required>
                            <option value="">-- Chọn dịch vụ --</option>
                            <%
                                List<Service> services = (List<Service>) request.getAttribute("services");
                                if (services != null && services.size() > 0) {
                                    for (Service srv : services) {
                            %>
                            <option value="<%= srv.getServiceId() %>"><%= srv.getName() %> - <%= srv.getPrice() %>đ</option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="appointmentDate">Ngày Hẹn</label>
                        <input type="date" id="appointmentDate" name="appointmentDate" required>
                    </div>
                    <div class="form-group">
                        <label for="appointmentTime">Giờ Hẹn</label>
                        <input type="time" id="appointmentTime" name="appointmentTime" required>
                    </div>
                </div>

                <div class="form-row full">
                    <div class="form-group">
                        <label for="notes">Ghi Chú (nếu có)</label>
                        <textarea id="notes" name="notes" placeholder="Nhập ghi chú của bạn..."></textarea>
                    </div>
                </div>

                <!-- CAPTCHA -->
               

                <!-- Submit Button -->
                <button type="submit" class="submit-btn">ĐĂNG KÝ</button>
            </form>
        </div>
    </main>

    <!-- Footer -->
    <footer>
        <p>&copy; 2026 Nha Khoa Kim. Tất cả quyền được bảo lưu.</p>
    </footer>
</body>
</html>

         