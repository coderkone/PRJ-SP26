package Model;
public class TreatmentItem {

    private Long id;
    private Long medicalRecordId;
    private Long serviceId;
    private Integer quantity;
    private Double unitPrice;

    public TreatmentItem() {}

    public TreatmentItem(Long id, Long medicalRecordId, Long serviceId, Integer quantity, Double unitPrice) {
        this.id = id;
        this.medicalRecordId = medicalRecordId;
        this.serviceId = serviceId;
        this.quantity = quantity;
        this.unitPrice = unitPrice;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Long getMedicalRecordId() { return medicalRecordId; }
    public void setMedicalRecordId(Long medicalRecordId) { this.medicalRecordId = medicalRecordId; }

    public Long getServiceId() { return serviceId; }
    public void setServiceId(Long serviceId) { this.serviceId = serviceId; }

    public Integer getQuantity() { return quantity; }
    public void setQuantity(Integer quantity) { this.quantity = quantity; }

    public Double getUnitPrice() { return unitPrice; }
    public void setUnitPrice(Double unitPrice) { this.unitPrice = unitPrice; }

}