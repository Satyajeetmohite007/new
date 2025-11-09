package com.mba.plantwala.controller;

import java.util.*;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import com.mba.plantwala.model.Plant;
import com.mba.plantwala.repository.PlantRepository;

@RestController
@RequestMapping("/api/chatbot")
@CrossOrigin("*")
public class ChatbotWebhookController {

    @Autowired
    private PlantRepository plantRepository;

    @PostMapping("/webhook")
    public ResponseEntity<Map<String, Object>> webhook(@RequestBody Map<String, Object> request) {
        String replyText = "Sorry, I couldn't understand that.";

        try {
            Map<String, Object> queryResult = (Map<String, Object>) request.get("queryResult");
            String userMessage = queryResult != null ? queryResult.getOrDefault("queryText", "").toString() : "";

            String intentName = "";
            if (queryResult != null && queryResult.get("intent") != null) {
                intentName = ((Map<String, Object>) queryResult.get("intent"))
                        .getOrDefault("displayName", "").toString();
            }

            // Fallback intent detection if none found
            if (intentName.isEmpty()) {
                intentName = detectIntentFromMessage(userMessage);
            }

            // Respond according to intent
            switch (intentName) {
                case "ShowAllPlants":
                    List<Plant> plants = plantRepository.findAll();
                    replyText = plants.isEmpty() ? "No plants are currently available."
                            : "Available plants: " + plants.stream()
                                    .map(Plant::getBreed)
                                    .collect(Collectors.joining(", ")) + ".";
                    break;

                case "GetPlantPrice":
                    String pricePlant = extractPlantName(queryResult, userMessage);
                    replyText = plantRepository.findByBreedIgnoreCase(pricePlant)
                            .map(p -> "The price of " + p.getBreed() + " is ₹" + p.getPrice() + ".")
                            .orElse("Sorry, I couldn't find the price for " + pricePlant + ".");
                    break;

                case "GetPlantStock":
                    String stockPlant = extractPlantName(queryResult, userMessage);
                    replyText = plantRepository.findByBreedIgnoreCase(stockPlant)
                            .map(p -> "Stock for " + p.getBreed() + ": " + p.getQty() + " units.")
                            .orElse("Sorry, I couldn't find stock info for " + stockPlant + ".");
                    break;

                case "GetPlantCare":
                    String carePlant = extractPlantName(queryResult, userMessage);
                    replyText = plantRepository.findByBreedIgnoreCase(carePlant)
                            .map(p -> "Care instructions for " + p.getBreed() + ": " + p.getDescription())
                            .orElse("Sorry, I couldn't find care info for " + carePlant + ".");
                    break;

                case "ShowIndoorPlants":
                    replyText = getPlantsByCategory("Indoor");
                    break;

                case "ShowFruitPlants":
                    replyText = getPlantsByCategory("Fruit");
                    break;

                case "ShowFloweringPlants":
                    replyText = getPlantsByCategory("Flowering");
                    break;

                case "NurseryOpeningHours":
                    replyText = "Our nursery is open from 9 AM to 8 PM every day.";
                    break;

                case "PaymentMethods":
                    replyText = "We accept Cash, UPI, and Card payments.";
                    break;

                case "ContactNursery":
                    replyText = "You can contact us at +91 8208014714 or WhatsApp at +91 8208014714.";
                    break;

                default:
                    replyText = "I'm still learning! You can ask about available plants, prices, or stock.";
            }

        } catch (Exception e) {
            e.printStackTrace();
            replyText = "An error occurred while processing your request.";
        }

        Map<String, Object> response = new HashMap<>();
        response.put("fulfillmentText", replyText);
        return ResponseEntity.ok(response);
    }

    // Extract plant name from Dialogflow parameters
    private String extractPlantName(Map<String, Object> queryResult, String fallbackMessage) {
        Map<String, Object> parameters = queryResult != null ? (Map<String, Object>) queryResult.get("parameters") : null;

        if (parameters != null && parameters.containsKey("plant")) {
            Object paramObj = parameters.get("plant");

            if (paramObj instanceof String && !((String) paramObj).isBlank()) return ((String) paramObj).trim();

            if (paramObj instanceof Map) {
                Map<?, ?> map = (Map<?, ?>) paramObj;
                if (map.containsKey("stringValue")) return map.get("stringValue").toString().trim();
            }
        }
        return fallbackMessage.trim();
    }

    // Helper to fetch plants by category
    private String getPlantsByCategory(String category) {
        List<Plant> plants = plantRepository.findByCategoryIgnoreCase(category);
        return plants.isEmpty() ? "No " + category.toLowerCase() + " plants available."
                : category + " plants: " + plants.stream().map(Plant::getBreed).collect(Collectors.joining(", ")) + ".";
    }

    // Simple fallback intent detection
    private String detectIntentFromMessage(String message) {
        String msg = message.toLowerCase();
        if (msg.contains("price") || msg.contains("cost") || msg.contains("how much")) return "GetPlantPrice";
        if (msg.contains("all plants") || msg.contains("available plants")) return "ShowAllPlants";
        if (msg.contains("stock") || msg.contains("quantity") || msg.contains("qty")) return "GetPlantStock";
        if (msg.contains("care of") || msg.contains("take care") || msg.contains("care tips")) return "GetPlantCare";
        if (msg.contains("indoor")) return "ShowIndoorPlants";
        if (msg.contains("fruit")) return "ShowFruitPlants";
        if (msg.contains("flower") || msg.contains("bloom")) return "ShowFloweringPlants";
        if (msg.contains("opening") || msg.contains("hours")) return "NurseryOpeningHours";
        if (msg.contains("payment") || msg.contains("method")) return "PaymentMethods";
        if (msg.contains("contact") || msg.contains("phone") || msg.contains("whatsapp")) return "ContactNursery";
        return "Unknown";
    }
}
