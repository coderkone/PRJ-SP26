package Model;


import java.time.LocalDateTime;

public class Appointment {
    private long id;
    private long patientId;
    private long dentistId;
    private long roomId;
    private LocalDateTime appointmentTime;
    private String status;
    private long createdBy;

    public Appointment() {}

    public Appointment(long patientId, long dentistId, long roomId,
                       LocalDateTime appointmentTime, String status, long createdBy) {
        this.patientId = patientId;
        this.dentistId = dentistId;
        this.roomId = roomId;
        this.appointmentTime = appointmentTime;
        this.status = status;
        this.createdBy = createdBy;
    }

    public long getPatientId() { return patientId; }
    public long getDentistId() { return dentistId; }
    public long getRoomId() { return roomId; }
    public LocalDateTime getAppointmentTime() { return appointmentTime; }
    public String getStatus() { return status; }
    public long getCreatedBy() { return createdBy; }
}