package com.mba.plantwala.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mba.plantwala.exception.PlantNotFoundException;
import com.mba.plantwala.model.Plant;
import com.mba.plantwala.model.User;
import com.mba.plantwala.repository.PlantRepository;
import com.mba.plantwala.repository.UserRepository;


@Service
public class PlantService implements IPlantService {


	    @Autowired
	    private PlantRepository cattleRepository;

	    @Autowired
	    private UserRepository userRepository;
	    
	    
	    @Override
	    public List<String> getAllDistinctCategories() {
	        return cattleRepository.findDistinctCategories();
	    }

		@Override
		public Optional<Plant> getCattleById(Integer id) {
			// TODO Auto-generated method stub
			return cattleRepository.findById(id);
		}

		@Override
		public Plant saveCattle(Integer userId, Plant cattle) {
		     // Fetch the user by ID
	        Optional<User> userOptional = userRepository.findById(userId);
	        
	        if (userOptional.isPresent()) {
	            User user = userOptional.get();
	            // Set the user for the cattle
	            cattle.setUser(user);

	            // Save the cattle information
	            return cattleRepository.save(cattle);
	        } else {
	            throw new RuntimeException("User not found with ID: " + userId);
	        }
	    }


		


		@Override
		public void deleteCattle(Integer cattleId) {
			// TODO Auto-generated method stub
			
			if(cattleRepository.existsById(cattleId)) {
				cattleRepository.deleteById(cattleId);
			}
			else {
				throw new PlantNotFoundException("Cattle with "+cattleId+" is not present");
			}
		}


		  @Override
		    public Plant saveCattle(Plant cattle) {
		        // Save the cattle to the repository (this will update if cattle already exists)
		        return cattleRepository.save(cattle);
		    }


		@Override
		public List<String> getAllDistinctBreeds() {
			return cattleRepository.findDistinctBreeds();
		}
		
		
		@Override
		public List<Plant> getCattleByBreedContainingIgnoreCase(String plantName) {
		    return cattleRepository.findByBreedContainingIgnoreCase(plantName);
		}
		
		public User findUserByUserId(Integer userId) {
		    return userRepository.findById(userId)
		            .orElseThrow(() -> new RuntimeException("User not found with id: " + userId));
		}

		@Override
		public List<Plant> getAllCattle() {
		    return cattleRepository.findAll();
		}

		@Override
		public List<Plant> getLowStockPlants(int threshold) {
			return cattleRepository.findByQtyLessThan(threshold);
		}




		



//		@Override
//		public List<Cattle> getmyCattles(Integer id) {
//			// TODO Auto-generated method stub
//			Optional<User> user1=userRepository.findById(id);
//			
//			return cattleRepository.findByUser(user1.get());
//			
//		}
}
