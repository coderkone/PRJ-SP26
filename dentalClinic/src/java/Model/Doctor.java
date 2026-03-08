package Model;

public class Doctor {
    private final long id;
    private final String name;
    private String specialization;

    public Doctor(long id, String name) {
        this.id = id;
        this.name = name;
    }

    public Doctor(long id, String name, String specialization) {
        this.id = id;
        this.name = name;
        this.specialization = specialization;
    }

    public long getId() { return id; }
    public String getName() { return name; }
    public String getSpecialization() { return specialization; }
}
