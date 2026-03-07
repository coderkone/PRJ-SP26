package Model;


public class Dentist {

    private int dentistId;
    private String fullName;
    private String phone;
    private String email;
    private String specialty;

    public Dentist() {
    }

    public Dentist(int dentistId, String fullName, String phone, String email, String specialty) {
        this.dentistId = dentistId;
        this.fullName = fullName;
        this.phone = phone;
        this.email = email;
        this.specialty = specialty;
    }

    public int getDentistId() {
        return dentistId;
    }

    public void setDentistId(int dentistId) {
        this.dentistId = dentistId;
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

    public String getSpecialty() {
        return specialty;
    }

    public void setSpecialty(String specialty) {
        this.specialty = specialty;
    }
}