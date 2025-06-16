package com.mba.plantwala.model;

import jakarta.persistence.*;
import java.time.LocalDate;
import java.util.List;

@Entity
@Table(name = "plant_requirement")
public class PlantRequirement {

    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private Long id;

    @Column(name = "customer_name")
    private String customerName;

    private String mobile;
    private String city;

    @Column(name = "advance_paid")
    private double advancePaid = 0.0;

    @Column(name = "requirement_date")
    private LocalDate requirementDate;

    private String status;

    // ✅ One-to-Many relation to hold multiple plants
    @OneToMany(mappedBy = "requirement", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<PlantRequirementItem> plantItems;

    // Getters & Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }

    public String getMobile() { return mobile; }
    public void setMobile(String mobile) { this.mobile = mobile; }

    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }

    public double getAdvancePaid() { return advancePaid; }
    public void setAdvancePaid(double advancePaid) { this.advancePaid = advancePaid; }

    public LocalDate getRequirementDate() { return requirementDate; }
    public void setRequirementDate(LocalDate requirementDate) { this.requirementDate = requirementDate; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    
    public List<PlantRequirementItem> getPlantItems() { return plantItems; }
    
    public List<PlantRequirementItem> getItems() {
        return this.plantItems;
    }

    public void setPlantItems(List<PlantRequirementItem> plantItems) {
        this.plantItems = plantItems;
        if (plantItems != null) {
            for (PlantRequirementItem item : plantItems) {
                item.setRequirement(this); // set the foreign key relationship
            }
        }
    }
}
