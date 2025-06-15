package com.mba.plantwala.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.mba.plantwala.dto.Sales;
import com.mba.plantwala.model.Plant;
import com.mba.plantwala.model.User;
import com.mba.plantwala.repository.PlantRepository;
import com.mba.plantwala.service.IPlantService;

@Controller
@RequestMapping("/saleC")
public class SaleController {
	
	@Autowired
	IPlantService plantService;
	
	@Autowired
	PlantRepository repo;
	
	@GetMapping("/setSale")
	String saveSelledItems(Model model) {
		
		return "sale";
	}
	
	@PostMapping("/setSale")
	String saveSelledItems(@ModelAttribute Sales sales ,Model model) {
		Optional<Plant> list;//=repo.findByBreed(sales.getName());
		
		//Integer i=list.get().getQty()-sales.getQty();
		Plant plan=new Plant();
	//	plan.setQty(i);
		
		//model.addAttribute("plants", list.get());
		
		return "selled";
	}
}
