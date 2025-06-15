package com.mba.plantwala.model;

import java.time.LocalDate;

import jakarta.persistence.*;

@Entity
@Table(name = "Plant")
public class Plant {

	@Id
	@GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "plant_seq")
	@SequenceGenerator(name = "plant_seq", sequenceName = "plant_seq", allocationSize = 1)
	private Integer id;


    private String breed;             // e.g. Mango
    @Column(name = "sub_breed")
    private String subBreed;         // e.g. Kesar (optional)

    private String color;
    private String bag;
    private String category;
    private String age;
    private Integer qty;
    private Double price;
    private String deworming;
    private LocalDate dewormingDate;
    private String description;

    @ManyToOne
    @JoinColumn(name = "user_id")
    private User user;

    // --- Constructors ---
    public Plant() {}

    public Plant(String breed, String subBreed) {
        this.breed = breed;
        this.subBreed = subBreed;
    }

    // --- Getters and Setters ---

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getBreed() {
        return breed;
    }

    public void setBreed(String breed) {
        this.breed = breed;
    }

    public String getSubBreed() {
        return subBreed;
    }

    public void setSubBreed(String subBreed) {
        this.subBreed = subBreed;
    }

    public String getColor() {
        return color;
    }

    public void setColor(String color) {
        this.color = color;
    }

    public String getBag() {
        return bag;
    }

    public void setBag(String bag) {
        this.bag = bag;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getAge() {
        return age;
    }

    public void setAge(String age) {
        this.age = age;
    }

    public Integer getQty() {
        return qty;
    }

    public void setQty(Integer qty) {
        this.qty = qty;
    }

    public Double getPrice() {
        return price;
    }

    public void setPrice(Double price) {
        this.price = price;
    }

    public String getDeworming() {
        return deworming;
    }

    public void setDeworming(String deworming) {
        this.deworming = deworming;
    }

    public LocalDate getDewormingDate() {
        return dewormingDate;
    }

    public void setDewormingDate(LocalDate dewormingDate) {
        this.dewormingDate = dewormingDate;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }
}
