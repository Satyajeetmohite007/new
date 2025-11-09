package com.mba.plantwala.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.mba.plantwala.model.Plant;
import com.mba.plantwala.model.User;

public interface PlantRepository extends JpaRepository<Plant, Integer> {

	
	@Query("SELECT DISTINCT p.breed FROM Plant p")
	List<String> findDistinctBreeds();
	
	List<Plant> findByBreedContainingIgnoreCase(String breed);

	@Query("SELECT DISTINCT p.category FROM Plant p WHERE p.category IS NOT NULL")
	List<String> findDistinctCategories();
	
	List<Plant> findByCategoryIgnoreCase(String category);
	
	Optional<Plant> findByBreedIgnoreCase(String breed);

	List<Plant> findByQtyLessThan(int qty);
	

}
