package com.mba.plantwala.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.mba.plantwala.model.Plant;
import com.mba.plantwala.model.User;
import com.mba.plantwala.repository.PlantRepository;
import com.mba.plantwala.service.IPlantService;
import com.mba.plantwala.service.IUserService;

import jakarta.servlet.http.HttpServletRequest;

@Controller
@RequestMapping("/cattle")
public class PlantController {

    @Autowired
    private IPlantService plantService;

    @Autowired
    private IUserService userService;

    @Autowired
    private PlantRepository plantRepository;


    @GetMapping("/getSubBreeds/{plantId}")
    @ResponseBody
    public List<String> getSubBreedsByPlantId(@PathVariable Integer plantId) {
        Optional<Plant> plantOptional = plantRepository.findById(plantId);
        if (plantOptional.isPresent()) {
            String breed = plantOptional.get().getBreed();
            return plantRepository.findByBreedIgnoreCase(breed).stream()
                    .map(Plant::getSubBreed)
                    .filter(sb -> sb != null && !sb.isBlank())
                    .distinct()
                    .toList();
        } else {
            return List.of(); // Return empty list if plant not found
        }
    }

    @GetMapping("/subplants/exists")
    @ResponseBody
    public boolean checkSubplants(@RequestParam("breed") String breed) {
        return !plantRepository.findByBreedIgnoreCase(breed.trim()).isEmpty();
    }
    
    @GetMapping("/view")
    public String viewCattleList(@RequestParam(required = false) String plantName, Model model, RedirectAttributes attribute) {
        List<Plant> plantList = (plantName != null && !plantName.isEmpty())
                ? plantService.getCattleByBreedContainingIgnoreCase(plantName)
                : plantService.getAllCattle();

        List<User> userList = userService.getAllUsers();
        model.addAttribute("cattleList", plantList);
        model.addAttribute("userList", userList);
        model.addAttribute("plantName", plantName);
        model.addAttribute("user", attribute.getAttribute("user"));

        return "view_cattle";
    }

    @GetMapping("/viewlist")
    public String viewMyCattleList(Model model, HttpServletRequest request) {
        Integer id = (Integer) request.getSession().getAttribute("user_id");
        if (id == null) return "redirect:/login";

        Optional<User> user = userService.findUserByUserId(id);
        model.addAttribute("cattleLis", user.get().getCattleList());

        return "my_cattle";
    }

    @GetMapping("/add")
    public String showCattleForm(Model model) {
        model.addAttribute("cattle", new Plant());
        model.addAttribute("breeds", plantService.getAllDistinctBreeds());
        model.addAttribute("categories", plantService.getAllDistinctCategories());
        return "cattle_form";
    }

    @PostMapping("/add")
    public String addCattle(@ModelAttribute Plant plant, HttpServletRequest request, RedirectAttributes redirect) {
        if (plant != null) {
            plant.setId(null); // ✅ Prevent "duplicate ID" errors

            Integer id = (Integer) request.getSession().getAttribute("user_id");

            if ("No".equals(plant.getDeworming())) {
                plant.setDeworming(null);
            }

            Plant saved = plantService.saveCattle(id, plant);
            redirect.addFlashAttribute("user", saved.getUser());
        }
        return "redirect:/cattle/view";
    }

    @GetMapping("/edit/{cattleId}")
    public String editCattle(@PathVariable Integer cattleId, @RequestParam(value = "id", required = false) Integer userId, Model model, HttpServletRequest request) {
        if (userId == null) {
            userId = (Integer) request.getSession().getAttribute("user_id");
        }

        Optional<Plant> plantOpt = plantService.getCattleById(cattleId);
        if (plantOpt.isEmpty()) return "redirect:/cattle/viewlist?id=" + userId;

        model.addAttribute("plant", plantOpt.get());
        model.addAttribute("userId", userId);
        model.addAttribute("categories", plantService.getAllDistinctCategories());

        return "edit";
    }

    @PostMapping("/edit/{cattleId}")
    public String updateCattle(@PathVariable Integer cattleId,
                               @ModelAttribute("plant") Plant updatedPlant,
                               HttpServletRequest request,
                               RedirectAttributes redirectAttributes) {

        Integer userId = (Integer) request.getSession().getAttribute("user_id");
        Optional<Plant> existingOpt = plantService.getCattleById(cattleId);

        if (existingOpt.isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "Plant not found.");
            return "redirect:/cattle/viewlist?id=" + userId;
        }

        Plant existing = existingOpt.get();

        existing.setColor(updatedPlant.getColor());
        existing.setBag(updatedPlant.getBag());
        existing.setAge(updatedPlant.getAge());
        existing.setQty(updatedPlant.getQty());
        existing.setPrice(updatedPlant.getPrice());
        existing.setCategory(updatedPlant.getCategory());

        plantService.saveCattle(existing);

        redirectAttributes.addFlashAttribute("success", "Plant updated successfully!");
        return "redirect:/cattle/viewlist?id=" + userId;
    }


    @GetMapping("/delete/{plantId}")
    public String deletePlant(@PathVariable Integer plantId, @RequestParam("id") Integer userId, RedirectAttributes redirectAttributes) {
        Optional<Plant> plantOpt = plantService.getCattleById(plantId);
        if (plantOpt.isEmpty()) {
            redirectAttributes.addFlashAttribute("error", "Plant not found.");
        } else {
            try {
                plantService.deleteCattle(plantId);
                redirectAttributes.addFlashAttribute("success", "Plant deleted successfully!");
            } catch (DataIntegrityViolationException e) {
                redirectAttributes.addFlashAttribute("error", "Cannot delete this plant. It is linked to a transaction or other data.");
            } catch (Exception e) {
                redirectAttributes.addFlashAttribute("error", "An unexpected error occurred: " + e.getMessage());
            }
        }
        return "redirect:/cattle/viewlist?id=" + userId;
    }

    @GetMapping("details/{id}")
    public String viewPlantDetails(@PathVariable Integer id, Model model) {
        Optional<Plant> plant = plantRepository.findById(id);
        if (plant.isPresent()) {
            model.addAttribute("plant", plant.get());
            return "plant_details";
        } else {
            model.addAttribute("error", "Plant not found");
            return "redirect:/cattle/view";
        }
        
    }
    
    
}
