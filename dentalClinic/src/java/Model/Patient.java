package Model;


public class Patient {

    private int patientId;
    private String fullName;
    private String phone;
    private String email;
    private String address;
    private String gender;

    public Patient() {
    }

    public Patient(int patientId, String fullName, String phone, String email, String address, String gender) {
        this.patientId = patientId;
        this.fullName = fullName;
        this.phone = phone;
        this.email = email;
        this.address = address;
        this.gender = gender;
    }

    public int getPatientId() {
        return patientId;
    }

    public void setPatientId(int patientId) {
        this.patientId = patientId;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }
}