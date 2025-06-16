package com.mba.plantwala.model;

import jakarta.persistence.*;

@Entity
@Table(name = "plant_requirement_item")
public class PlantRequirementItem {

    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private Long id;

    @Column(name = "plant_name")
    private String plantName;

    private String breed;

    private int quantity;

    @Column(name = "bag_size")
    private String bagSize;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "requirement_id")
    private PlantRequirement requirement;

    // Getters & Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getPlantName() { return plantName; }
    public void setPlantName(String plantName) { this.plantName = plantName; }

    public String getBreed() { return (breed == null || breed.trim().isEmpty()) ? "N/A" : breed; }
    public void setBreed(String breed) { this.breed = breed; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public String getBagSize() { return bagSize; }
    public void setBagSize(String bagSize) { this.bagSize = bagSize; }

    public PlantRequirement getRequirement() { return requirement; }
    public void setRequirement(PlantRequirement requirement) { this.requirement = requirement; }
}
