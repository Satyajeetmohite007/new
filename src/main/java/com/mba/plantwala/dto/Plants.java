package com.mba.plantwala.dto;

public class Plants {

    private String plantName;
    private String category;
    private Integer quantity;
    private Double price;
    private Double totalAmount;
    private String subPlantName; // Added for subcategory (variety)
    private Long subPlantId;     // Added for database ID tracking

    public Plants() {
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public Double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(Double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getPlantName() {
        return plantName;
    }

    public void setPlantName(String plantName) {
        this.plantName = plantName;
    }

    public Integer getQuantity() {
        return quantity;
    }

    public void setQuantity(Integer quantity) {
        this.quantity = quantity;
    }

    public Double getPrice() {
        return price;
    }

    public void setPrice(Double price) {
        this.price = price;
    }

    public String getSubPlantName() {
        return subPlantName;
    }

    public void setSubPlantName(String subPlantName) {
        this.subPlantName = subPlantName;
    }

    public Long getSubPlantId() {
        return subPlantId;
    }

    public void setSubPlantId(Long subPlantId) {
        this.subPlantId = subPlantId;
    }
} 
