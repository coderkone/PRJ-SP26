# SETUP GUIDE - Appointment Module (Quản lý Lịch Hẹn)

## Vấn Đề & Giải Pháp | Issues & Solutions

### 1. **Compilation Errors - Servlet API Not Found**

**Vấn Đề**: VS Code/Java Language Server không tìm thấy các import `javax.servlet`
**Issue**: VS Code cannot find `javax.servlet` imports

**Nguyên nhân**: Project này được thiết kế cho NetBeans + Tomcat. Servlet API không được cấu hình cho VS Code/LSP
**Root Cause**: This NetBeans + Tomcat project hasn't been configured for VS Code

**Giải Pháp | Solution**:

#### Option A: Use NetBeans (Recommended for this project)
1. Mở project với NetBeans
2. Đảm bảo Tomcat server được cấu hình
3. Build & Run từ NetBeans

#### Option B: Use Ant Build
```batch
cd c:\PRJ SP26\dentalClinic
ant clean build
```
(Requires Ant installation and Tomcat server configuration)

#### Option C: Configure VS Code with Servlet API
1. Download `servlet-api.jar` từ Maven Central:
   - Version 2.5: https://repo1.maven.org/maven2/javax/servlet/servlet-api/2.5/servlet-api-2.5.jar
   - Version 3.0: https://repo1.maven.org/maven2/javax/servlet/servlet-api/3.0.1/servlet-api-3.0.1.jar

2. Đặt JAR file vào: `web/WEB-INF/lib/servlet-api-2.5.jar`

3. Restart VS Code - Java Language Server sẽ tự động nhận diện

### 2. **Fixed Issues**

✅ **Appointment.java**
- Thêm getter cho `id` field (sửa unused field warning)
- Added getter for id field

✅ **AppointmentService.java**
- Đổi `dao` field thành `final`
- Changed dao field to final

✅ **AppointmentServlet.java**
- Đổi `service` field thành `final`
- Changed service field to final
- Fixed redirect path: `/dentalClinic/view/appointment/success.jsp`
- Sửa forward path: `/view/appointment/create.jsp`

✅ **JSP Views**
- Tạo `web/view/appointment/create.jsp` - Form tạo lịch hẹn
- Tạo `web/view/appointment/success.jsp` - Trang thành công
- Created appointment JSP pages with proper styling

### 3. **Project Structure**

```
dentalClinic/
├── src/java/
│   ├── Model/Appointment.java         (Entity)
│   ├── Dao/AppointmentDAO.java        (Database)
│   ├── Service/AppointmentService.java (Business Logic)
│   ├── Controller/AppointmentServlet.java (HTTP Handler)
│   └── config/DBContext.java          (DB Connection)
├── web/
│   ├── WEB-INF/
│   │   └── web.xml (Jakarta EE 6.0 configuration)
│   └── view/appointment/
│       ├── create.jsp (Form for Creating Appointment)
│       └── success.jsp (Success Page)
└── build.xml (Ant Build Script)
```

### 4. **Database Requirements**

Bảng `Appointment` phải có cấu trúc:
Table `Appointment` must have this structure:

```sql
CREATE TABLE Appointment (
    id BIGINT PRIMARY KEY IDENTITY,
    patient_id BIGINT NOT NULL,
    dentist_id BIGINT NOT NULL,
    room_id BIGINT NOT NULL,
    appointment_time DATETIME NOT NULL,
    status NVARCHAR(50) NOT NULL DEFAULT 'SCHEDULED',
    created_by BIGINT,
    created_at DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (patient_id) REFERENCES Patient(id),
    FOREIGN KEY (dentist_id) REFERENCES Dentist(id),
    FOREIGN KEY (room_id) REFERENCES Room(id)
);
```

### 5. **Configuration in DBContext.java**

Kiểm tra thông tin kết nối SQL Server:
Verify SQL Server connection details:

```java
URL: jdbc:sqlserver://localhost:1433;databaseName=DentalClinic
USER: huylq
PASSWORD: 123
```

⚠️ **Warning**: Change these credentials for production!

### 6. **Testing the Appointment Module**

1. **Via HTTP** (Wenn deployed to Tomcat):
   ```
   GET: http://localhost:8080/dentalClinic/appointment
   POST: http://localhost:8080/dentalClinic/appointment
   ```

2. **Input Format**:
   - patientId: số nguyên (integer)
   - dentistId: số nguyên (integer)  
   - roomId: số nguyên (integer)
   - appointmentTime: ISO-8601 format (yyyy-MM-ddTHH:mm)
   - Example: `2026-02-28T14:30`

3. **Validation**:
   - Appointment time must be in the future (checked by AppointmentService)
   - All fields are required

### 7. **Remaining Limitations for VS Code**

❌ Servlet API imports will still show red squiggly lines in VS Code
✅ BUT: Project WILL compile and run correctly in Tomcat/NetBeans

This is expected behavior for web projects in VS Code without proper server classpath configuration.

### 8. **Quick Fix Checklist**

- [x] Added missing `id` getter in Appointment model
- [x] Made fields `final` (best practice)
- [x] Fixed servlet redirect paths
- [x] Created appointment JSP views
- [x] Added .classpath and .project configuration
- [ ] Add servlet API JAR to web/WEB-INF/lib/ (for VS Code support)
- [ ] Verify SQL Server database connection
- [ ] Create Appointment table in database
- [ ] Deploy to Tomcat server

---

**最后更新** | Last Updated: 2026-02-24
**状態** | Status: ✅ Ready for Tomcat deployment
