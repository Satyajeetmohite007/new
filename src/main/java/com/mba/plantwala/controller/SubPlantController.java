//package com.mba.plantwala.controller;
//
//import com.mba.plantwala.repository.SubPlantRepository;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.stereotype.Controller;
//import org.springframework.web.bind.annotation.*;
//
//import java.util.List;
//
//@Controller
//public class SubPlantController {
//
//    @Autowired
//    SubPlantRepository subPlantRepository;
//
//    @GetMapping("/getVarieties/{plantId}")
//    @ResponseBody
//    public List<String> getVarietiesByPlantId(@PathVariable("plantId") Integer plantId) {
//        List<String> varieties = subPlantRepository.findVarietiesByPlantId(plantId);
//        System.out.println("Found varieties: " + varieties);
//        return varieties;
//    }
//
//}
