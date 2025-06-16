package com.mba.plantwala.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.mba.plantwala.model.PlantRequirement;

public interface PlantRequirementRepository extends JpaRepository<PlantRequirement, Long> {
}
