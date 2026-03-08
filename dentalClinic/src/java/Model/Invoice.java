package Model;

import java.time.LocalDateTime;

public class Invoice {

    private Long id;
    private Long appointmentId;
    private Double totalAmount;
    private Double paidAmount;
    private String status;
    private LocalDateTime createdAt;

    public Invoice() {}

    public Invoice(Long id, Long appointmentId, Double totalAmount, Double paidAmount, String status, LocalDateTime createdAt) {
        this.id = id;
        this.appointmentId = appointmentId;
        this.totalAmount = totalAmount;
        this.paidAmount = paidAmount;
        this.status = status;
        this.createdAt = createdAt;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Long getAppointmentId() { return appointmentId; }
    public void setAppointmentId(Long appointmentId) { this.appointmentId = appointmentId; }

    public Double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(Double totalAmount) { this.totalAmount = totalAmount; }

    public Double getPaidAmount() { return paidAmount; }
    public void setPaidAmount(Double paidAmount) { this.paidAmount = paidAmount; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

}