package com.mba.plantwala.controller;

import java.time.LocalDate;
import java.util.List;

import com.mba.plantwala.model.PlantRequirement;
import com.mba.plantwala.model.PlantRequirementItem;
import com.mba.plantwala.repository.PlantRequirementItemRepository;
import com.mba.plantwala.repository.PlantRequirementRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/requirement")
public class RequirementController {

    @Autowired
    private PlantRequirementRepository requirementRepo;

    @Autowired
    private PlantRequirementItemRepository itemRepo;

    @GetMapping("/for")
    public String showFor(Model model) {
        model.addAttribute("requirement", new PlantRequirement());
        return "customer_requirement_form";
    }
    
    @GetMapping("/form")
    public String showForm(Model model) {
        model.addAttribute("requirement", new PlantRequirement());
        return "requirement_form";
    }
    
    @PostMapping("/save")
    public String submitRequiremen(@ModelAttribute PlantRequirement requirement) {
        requirement.setRequirementDate(LocalDate.now());

        // Set bidirectional relation for all items
        if (requirement.getPlantItems() != null) {
            for (PlantRequirementItem item : requirement.getPlantItems()) {
                item.setRequirement(requirement);
            }
        }

        requirementRepo.save(requirement);
        return "redirect:/requirement/lis";
    }

    @PostMapping("/submit")
    public String submitRequirement(@ModelAttribute PlantRequirement requirement) {
        requirement.setRequirementDate(LocalDate.now());

        // Set bidirectional relation for all items
        if (requirement.getPlantItems() != null) {
            for (PlantRequirementItem item : requirement.getPlantItems()) {
                item.setRequirement(requirement);
            }
        }

        requirementRepo.save(requirement);
        return "redirect:/requirement/list";
    }

    @GetMapping("/list")
    public String viewAll(Model model) {
        model.addAttribute("requirements", requirementRepo.findAll());
        return "requirement_list";
    }

    @GetMapping("/lis")
    public String viewAl(Model model) {
        model.addAttribute("requirements", requirementRepo.findAll());

        model.addAttribute("reques", "Requirement Submitted Successfully");
        return "customer_requirement_list";
    }
    
    @GetMapping("/edit/{id}")
    public String editRequirement(@PathVariable Long id, Model model) {
        PlantRequirement req = requirementRepo.findById(id).orElseThrow();
        model.addAttribute("requirement", req);
        return "requirement_edit";
    }

    @PostMapping("/update/{id}")
    public String updateRequirement(@PathVariable Long id,
                                    @ModelAttribute PlantRequirement updatedReq) {

        PlantRequirement existing = requirementRepo.findById(id).orElseThrow();

        // Update basic fields
        existing.setCustomerName(updatedReq.getCustomerName());
        existing.setMobile(updatedReq.getMobile());
        existing.setCity(updatedReq.getCity());
        existing.setAdvancePaid(updatedReq.getAdvancePaid());
        existing.setStatus(updatedReq.getStatus());
        existing.setRequirementDate(LocalDate.now());

        // Clear existing items to allow orphanRemoval to work properly
        existing.getPlantItems().clear();

        // Add new items and set their back-reference
        if (updatedReq.getPlantItems() != null) {
            for (PlantRequirementItem item : updatedReq.getPlantItems()) {
                item.setRequirement(existing);
                existing.getPlantItems().add(item);
            }
        }

        requirementRepo.save(existing);
        return "redirect:/requirement/list";
    }
    
    @PostMapping("/delet/{id}")
    public String deleteRequiremen(@PathVariable Long id) {
        PlantRequirement req = requirementRepo.findById(id).orElse(null);
        if (req != null) {
            requirementRepo.delete(req);
        }
        return "redirect:/requirement/lis";
    }
    @PostMapping("/delete/{id}")
    public String deleteRequirement(@PathVariable Long id) {
        PlantRequirement req = requirementRepo.findById(id).orElse(null);
        if (req != null) {
            requirementRepo.delete(req);
        }
        return "redirect:/requirement/list";
    }

}
