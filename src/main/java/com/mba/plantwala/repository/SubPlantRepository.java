//package com.mba.plantwala.repository;
//
//import java.util.List;
//
//import org.springframework.data.jpa.repository.JpaRepository;
//import org.springframework.data.jpa.repository.Query;
//import org.springframework.data.repository.query.Param;
//
//import com.mba.plantwala.model.SubPlant;
//
//public interface SubPlantRepository extends JpaRepository<SubPlant, Long> {
//
//	    @Query("SELECT s.varietyName FROM SubPlant s WHERE s.plant.id = :plantId")
//	    List<String> findVarietiesByPlantId(@Param("plantId") Integer plantId);
//	}
//
//
