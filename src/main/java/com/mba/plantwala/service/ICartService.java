package com.mba.plantwala.service;

import java.util.List;

import com.mba.plantwala.dto.Plants;

public interface ICartService {
	
	 public Plants addOne(Plants plant);
	 public void updateInventory(List<Plants> plants);
}
