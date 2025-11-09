//package com.mba.plantwala.model;
//
//import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
//
//import jakarta.persistence.*;
//
//@Entity
//@Table(name = "subplant")
//@JsonIgnoreProperties({"hibernateLazyInitializer", "handler"})
//public class SubPlant {
//
//    @Id
//    @GeneratedValue(strategy = GenerationType.IDENTITY)
//    private Long id;
//
//    private String varietyName;
//    private Integer quantity;
//    private Double price;
//
//   
//    @ManyToOne(fetch = FetchType.LAZY)
//    @JoinColumn(name = "plant_id", nullable = false)
//    private Plant plant;
//
//    // Getters and Setters
//
//    public Long getId() {
//        return id;
//    }
//
//    public void setId(Long id) {
//        this.id = id;
//    }
//
//    public String getVarietyName() {
//        return varietyName;
//    }
//
//    public void setVarietyName(String varietyName) {
//        this.varietyName = varietyName;
//    }
//
//    public Integer getQuantity() {
//        return quantity;
//    }
//
//    public void setQuantity(Integer quantity) {
//        this.quantity = quantity;
//    }
//
//    public Double getPrice() {
//        return price;
//    }
//
//    public void setPrice(Double price) {
//        this.price = price;
//    }
//
//    public Plant getPlant() {
//        return plant;
//    }
//
//    public void setPlant(Plant plant) {
//        this.plant = plant;
//    }
//
//    @Override
//    public String toString() {
//        return "SubPlant{id=" + id +
//               ", varietyName='" + varietyName + '\'' +
//               ", quantity=" + quantity +
//               ", price=" + price +
//               '}';
//    }
//}
