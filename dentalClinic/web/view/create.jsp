<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Create Appointment</title>
</head>
<body>

<h2>Create Appointment</h2>

<form method="post">
    Patient ID: <input type="text" name="patientId"/><br/>
    Dentist ID: <input type="text" name="dentistId"/><br/>
    Room ID: <input type="text" name="roomId"/><br/>
    Appointment Time (yyyy-MM-ddTHH:mm): 
    <input type="text" name="appointmentTime"/><br/>

    <button type="submit">Create</button>
</form>

<p style="color:red;">
    ${error}
</p>

</body>
</html>