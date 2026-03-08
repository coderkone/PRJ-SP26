package Model;

import java.time.LocalDateTime;

public class Prescription {

    private Long id;
    private Long medicalRecordId;
    private LocalDateTime createdAt;

    public Prescription() {}

    public Prescription(Long id, Long medicalRecordId, LocalDateTime createdAt) {
        this.id = id;
        this.medicalRecordId = medicalRecordId;
        this.createdAt = createdAt;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Long getMedicalRecordId() { return medicalRecordId; }
    public void setMedicalRecordId(Long medicalRecordId) { this.medicalRecordId = medicalRecordId; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

}