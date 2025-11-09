package com.mba.plantwala.service;

import java.util.List;
import java.util.Optional;

import com.mba.plantwala.model.Plant;
import com.mba.plantwala.model.User;


public interface IPlantService {
	public Plant saveCattle(Integer userId, Plant cattle);
	public List<Plant> getAllCattle();
	public Optional<Plant> getCattleById(Integer id);
	public void deleteCattle(Integer cattleId);
	public Plant saveCattle(Plant existingCattle);
	public List<String> getAllDistinctBreeds();
	public List<Plant> getCattleByBreedContainingIgnoreCase(String plantName);
	List<String> getAllDistinctCategories();
	public User findUserByUserId(Integer userId);
	public List<Plant> getLowStockPlants(int threshold);

}