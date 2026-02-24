<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="Model.Doctor" %>
<html>
<head>
    <title>Đặt Lịch Khám</title>
    <style>
        * { margin: 0; padding: 0; }
        body {
            background: linear-gradient(135deg, #2d2054 0%, #1a0f2e 100%);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            padding: 20px;
        }
        .container {
            max-width: 900px;
            margin: 30px auto;
            text-align: center;
        }
        .logo { color: #fff; font-size: 28px; margin-bottom: 30px; font-weight: bold; }
        .content {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            margin-bottom: 30px;
        }
        .section { text-align: left; }
        .section h3 {
            color: #fff;
            margin-bottom: 15px;
            font-size: 16px;
            text-transform: uppercase;
        }
        input, select, textarea {
            width: 100%;
            padding: 12px;
            margin-bottom: 12px;
            border: none;
            border-radius: 25px;
            font-size: 14px;
            box-sizing: border-box;
        }
        input, select { background: #fff; color: #333; }
        textarea {
            background: #fff;
            color: #333;
            border-radius: 15px;
            grid-column: 1 / -1;
            resize: vertical;
            min-height: 80px;
        }
        .time-options {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
            margin-bottom: 12px;
        }
        .btn-time {
            padding: 10px;
            background: #ccc;
            border: none;
            border-radius: 20px;
            cursor: pointer;
            font-weight: bold;
            transition: 0.3s;
        }
        .btn-time.active {
            background: #5a7ba3;
            color: #fff;
        }
        .time-slots {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            gap: 8px;
            margin-bottom: 12px;
        }
        .btn-slot {
            padding: 8px;
            background: #ccc;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 13px;
        }
        .btn-slot.selected {
            background: #5a7ba3;
            color: #fff;
        }
        .btn-submit {
            background: #9b8db8;
            color: #fff;
            padding: 15px 40px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            width: 260px;
            border: none;
            border-radius: 25px;
            transition: 0.3s;
            grid-column: 1 / -1;
        }
        .btn-submit:hover { background: #8073a0; }
        .error {
            color: #ff6b6b;
            background: #fff;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="logo">Vinalign</div>
    
    <% if (request.getAttribute("error") != null) { %>
        <div class="error">⚠️ ${error}</div>
    <% } %>
    
    <form method="post" action="/dentalClinic/appointment">
        <div class="content">
            <div class="section">
                <h3>Thông Tin Khách Hàng</h3>
                <input type="text" name="patientName" placeholder="Họ tên" required/>
                <select name="branch" required>
                    <option value="">-- Chọn chi nhánh --</option>
                    <option value="Hà Nội">Hà Nội</option>
                    <option value="TP Hồ Chí Minh">TP Hồ Chí Minh</option>
                    <option value="Đà Nẵng">Đà Nẵng</option>
                    <option value="Cần Thơ">Cần Thơ</option>
                </select>
            </div>
            
            <div class="section">
                <h3>Chọn Chi Nhánh & Bác Sĩ</h3>
                <select name="doctorName" required>
                    <option value="">-- Chọn bác sĩ --</option>
                    <%
                        List<Doctor> doctors = (List<Doctor>) request.getAttribute("doctors");
                        if (doctors != null) {
                            for (Doctor doctor : doctors) {
                    %>
                    <option value="<%= doctor.getName() %>"><%= doctor.getName() %></option>
                    <%
                            }
                        }
                    %>
                </select>
            </div>
            
            <div class="section">
                <h3>Ngày Đến Khám</h3>
                <input type="date" name="appointmentDate" required/>
            </div>
            
            <div class="section">
                <h3>Giờ Đến Khám</h3>
                <div class="time-options">
                    <button type="button" class="btn-time active" onclick="selectShift(this, 'Sáng')">Sáng</button>
                    <button type="button" class="btn-time" onclick="selectShift(this, 'Chiều')">Chiều</button>
                </div>
                <div class="time-slots">
                    <button type="button" class="btn-slot" onclick="selectTime(this, '08:30')">08:30</button>
                    <button type="button" class="btn-slot" onclick="selectTime(this, '09:00')">09:00</button>
                    <button type="button" class="btn-slot" onclick="selectTime(this, '09:30')">09:30</button>
                    <button type="button" class="btn-slot" onclick="selectTime(this, '10:00')">10:00</button>
                    <button type="button" class="btn-slot" onclick="selectTime(this, '10:30')">10:30</button>
                    <button type="button" class="btn-slot" onclick="selectTime(this, '11:00')">11:00</button>
                </div>
                <input type="hidden" name="appointmentTime" id="appointmentTime" required/>
            </div>
        </div>
        
        <textarea name="notes" placeholder="Để lại lời nhắn"></textarea>
        
        <button type="submit" class="btn-submit">ĐẶT LỊCH</button>
    </form>
</div>

<script>
    function selectShift(btn, shift) {
        document.querySelectorAll('.btn-time').forEach(b => b.classList.remove('active'));
        btn.classList.add('active');
    }
    
    function selectTime(btn, time) {
        document.querySelectorAll('.btn-slot').forEach(b => b.classList.remove('selected'));
        btn.classList.add('selected');
        document.getElementById('appointmentTime').value = time;
    }
</script>
</body>
</html>
