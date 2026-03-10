package Model;

import java.math.BigDecimal;

public class Service {

    private int serviceId;
    private String name;
    private BigDecimal price;
    private String description;

    public Service() {
    }

    public Service(int serviceId, String name, BigDecimal price) {
        this.serviceId = serviceId;
        this.name = name;
        this.price = price;
    }

    public Service(int serviceId, String name, BigDecimal price, String description) {
        this.serviceId = serviceId;
        this.name = name;
        this.price = price;
        this.description = description;
    }

    public int getServiceId() {
        return serviceId;
    }

    public void setServiceId(int serviceId) {
        this.serviceId = serviceId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}
