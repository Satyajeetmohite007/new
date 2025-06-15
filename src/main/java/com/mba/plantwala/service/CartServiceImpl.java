package com.mba.plantwala.service;

import com.mba.plantwala.dto.Plants;
import com.mba.plantwala.model.Plant;
import com.mba.plantwala.repository.PlantRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class CartServiceImpl implements ICartService {

    @Autowired
    PlantRepository repo;

    @Override
    public Plants addOne(Plants plant) {
        String name = plant.getPlantName();
        if (name != null) {
            name = name.trim().toLowerCase();
            Optional<Plant> dbPlantOpt = repo.findByBreedIgnoreCase(plant.getPlantName().trim());

            dbPlantOpt.ifPresentOrElse(
                    dbPlant -> plant.setPrice(dbPlant.getPrice()),
                    () -> plant.setPrice(0.0)
            );
        } else {
            plant.setPrice(0.0);
        }
        return plant;
    }

    @Override
    public void updateInventory(List<Plants> plants) {
        for (Plants p : plants) {
        	Optional<Plant> dbPlantOpt = repo.findByBreedIgnoreCase(p.getPlantName().trim());

            dbPlantOpt.ifPresent(dbPlant -> {
                int updatedQty = dbPlant.getQty() - p.getQuantity();
                dbPlant.setQty(Math.max(updatedQty, 0));
                repo.save(dbPlant);
            });
        }
    }
}