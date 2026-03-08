package Model;

import java.time.LocalDate;

public class Appointment {

    private long id;
    private String patientName;
    private String doctorName;
    private String branch;
    private LocalDate appointmentDate;
    private String appointmentTime;
    private String notes;
    private String status;
    private long createdBy;

    public Appointment() {}

    public Appointment(String patientName, String doctorName, String branch,
                       LocalDate appointmentDate, String appointmentTime,
                       String notes, String status, long createdBy) {
        this.patientName = patientName;
        this.doctorName = doctorName;
        this.branch = branch;
        this.appointmentDate = appointmentDate;
        this.appointmentTime = appointmentTime;
        this.notes = notes;
        this.status = status;
        this.createdBy = createdBy;
    }

    public long getId() { return id; }
    public void setId(long id) { this.id = id; }

    public String getPatientName() { return patientName; }
    public void setPatientName(String patientName) { this.patientName = patientName; }

    public String getDoctorName() { return doctorName; }
    public void setDoctorName(String doctorName) { this.doctorName = doctorName; }

    public String getBranch() { return branch; }
    public void setBranch(String branch) { this.branch = branch; }

    public LocalDate getAppointmentDate() { return appointmentDate; }
    public void setAppointmentDate(LocalDate appointmentDate) { this.appointmentDate = appointmentDate; }

    public String getAppointmentTime() { return appointmentTime; }
    public void setAppointmentTime(String appointmentTime) { this.appointmentTime = appointmentTime; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public long getCreatedBy() { return createdBy; }
    public void setCreatedBy(long createdBy) { this.createdBy = createdBy; }
}