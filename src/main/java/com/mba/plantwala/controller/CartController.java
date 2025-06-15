// =========================
// CartController.java (Updated with SubPlant handling)
// =========================
package com.mba.plantwala.controller;

import com.mba.plantwala.dto.Plants;
import com.mba.plantwala.model.Plant;
import com.mba.plantwala.model.Transaction;
import com.mba.plantwala.model.TransactionItem;
import com.mba.plantwala.repository.PlantRepository;
import com.mba.plantwala.repository.TransactionRepository;
import com.mba.plantwala.service.IPlantService;
import com.mba.plantwala.utils.PdfGenerator;

import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.io.File;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.time.LocalDate;
import java.util.*;
import java.util.concurrent.atomic.AtomicInteger;

@Controller
@RequestMapping("/mycart")
public class CartController {

    @Autowired
    private IPlantService plantService;

    @Autowired
    private PlantRepository repo;

    @Autowired
    private TransactionRepository transactionRepo;

    private AtomicInteger receiptCounter = new AtomicInteger(1000);
    private final double GST_PERCENTAGE = 0.0;

    @GetMapping("/addtocart")
    public String showAddForm(Model model, HttpSession session) {
        List<Plants> cart = (List<Plants>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();
        model.addAttribute("cartdata", cart);
        model.addAttribute("plant", new Plant());
        model.addAttribute("plantList", plantService.getAllCattle());
        return "cart";
    }

    @PostMapping("/addtocart")
    public String addToCart(@RequestParam("plantId") Integer plantId,
                            @RequestParam(value = "subPlantName", required = false) String subPlantName,
                            @RequestParam("quantity") Integer quantity,
                            @RequestParam(value = "editing", required = false) Boolean editing,
                            HttpSession session,
                            Model model) {

        List<Plants> cart = (List<Plants>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();

        Optional<Plant> dbPlant = repo.findById(plantId);
        if (dbPlant.isEmpty()) {
            model.addAttribute("error", "Invalid plant selected.");
            return reloadCart(model, cart);
        }

        Plant plantEntity = dbPlant.get();

        if (plantEntity.getQty() < quantity) {
            model.addAttribute("error", "Only " + plantEntity.getQty() + " items available for " + plantEntity.getBreed());
            return reloadCart(model, cart);
        }

        if (Boolean.TRUE.equals(editing)) {
            cart.removeIf(p -> p.getPlantName().equalsIgnoreCase(plantEntity.getBreed()) &&
                              (subPlantName == null || p.getSubPlantName().equalsIgnoreCase(subPlantName)));
        }

        Plants newPlant = new Plants();
        newPlant.setPlantName(plantEntity.getBreed());
        newPlant.setSubPlantName(subPlantName != null ? subPlantName : "");
        newPlant.setQuantity(quantity);
        newPlant.setPrice(plantEntity.getPrice());
        newPlant.setCategory(plantEntity.getCategory());

        double originalTotal = plantEntity.getPrice() * quantity;
        double discount = (Double) session.getAttribute("discount") != null ? (Double) session.getAttribute("discount") : 0.0;
        double discounted = originalTotal - (originalTotal * discount / 100.0);
        newPlant.setTotalAmount(Math.round(discounted * 100.0) / 100.0);

        cart.add(newPlant);

        // Update all totals
        double totalBefore = 0;
        double totalAfter = 0;
        for (Plants p : cart) {
            double orig = p.getPrice() * p.getQuantity();
            totalBefore += orig;
            double disc = orig - (orig * discount / 100.0);
            p.setTotalAmount(Math.round(disc * 100.0) / 100.0);
            totalAfter += p.getTotalAmount();
        }

        double taxAmount = (totalAfter * GST_PERCENTAGE) / 100;
        double finalAmount = totalAfter + taxAmount;

        session.setAttribute("cart", cart);
        model.addAttribute("cartdata", cart);
        model.addAttribute("plantList", plantService.getAllCattle());
        model.addAttribute("plant", new Plant());
        model.addAttribute("discount", discount);
        model.addAttribute("totalBefore", totalBefore);
        model.addAttribute("totalAfter", totalAfter);
        model.addAttribute("taxAmount", taxAmount);
        model.addAttribute("finalAmount", finalAmount);
        model.addAttribute("gst", GST_PERCENTAGE);

        return "cart";
    }



    private String reloadCart(Model model, List<Plants> cart) {
        model.addAttribute("cartdata", cart);
        model.addAttribute("plant", new Plant());
        model.addAttribute("plantList", plantService.getAllCattle());
        return "cart";
    }

    @PostMapping("/edit")
    public String editCartItem(@RequestParam String name, HttpSession session, Model model) {
        List<Plants> cart = (List<Plants>) session.getAttribute("cart");
        Plants plantToEdit = null;

        if (cart != null) {
            for (Plants p : cart) {
                if (p.getPlantName().equalsIgnoreCase(name)) {
                    plantToEdit = p;
                    break;
                }
            }
        }

        model.addAttribute("cartdata", cart);
        model.addAttribute("plant", plantToEdit != null ? plantToEdit : new Plants());
        model.addAttribute("plantList", plantService.getAllCattle());
        model.addAttribute("editMode", true);
        return "cart";
    }

    @PostMapping("/remove")
    public String removeFromCart(@RequestParam("name") String name, HttpSession session, Model model) {
        List<Plants> cart = (List<Plants>) session.getAttribute("cart");
        if (cart != null) {
            cart.removeIf(p -> p.getPlantName().equalsIgnoreCase(name));
            session.setAttribute("cart", cart);
        }
        model.addAttribute("cartdata", cart);
        model.addAttribute("plant", new Plant());
        model.addAttribute("plantList", plantService.getAllCattle());
        return "cart";
    }

    @PostMapping("/applydiscount")
    public String applyDiscount(@RequestParam("discount") double discount, HttpSession session, Model model) {
        List<Plants> cart = (List<Plants>) session.getAttribute("cart");
        double totalBefore = 0;
        double totalAfter = 0;
        if (cart != null) {
            for (Plants p : cart) {
                double original = p.getPrice() * p.getQuantity();
                totalBefore += original;
                double discounted = original - (original * discount / 100.0);
                p.setTotalAmount(Math.round(discounted * 100.0) / 100.0);
                totalAfter += p.getTotalAmount();
            }
            session.setAttribute("cart", cart);
        }
        double taxAmount = (totalAfter * GST_PERCENTAGE) / 100;
        double finalAmount = totalAfter + taxAmount;

        model.addAttribute("cartdata", cart);
        model.addAttribute("discount", discount);
        model.addAttribute("totalBefore", totalBefore);
        model.addAttribute("totalAfter", totalAfter);
        model.addAttribute("taxAmount", taxAmount);
        model.addAttribute("finalAmount", finalAmount);
        model.addAttribute("gst", GST_PERCENTAGE);
        model.addAttribute("plant", new Plant());
        model.addAttribute("plantList", plantService.getAllCattle());
        return "cart";
    }

    @PostMapping("/removediscount")
    public String removeDiscount(HttpSession session, Model model) {
        List<Plants> cart = (List<Plants>) session.getAttribute("cart");
        double total = 0;
        if (cart != null) {
            for (Plants p : cart) {
                double original = p.getPrice() * p.getQuantity();
                p.setTotalAmount(Math.round(original * 100.0) / 100.0);
                total += p.getTotalAmount();
            }
            session.setAttribute("cart", cart);
        }
        double taxAmount = (total * GST_PERCENTAGE) / 100;
        double finalAmount = total + taxAmount;

        model.addAttribute("cartdata", cart);
        model.addAttribute("discount", 0);
        model.addAttribute("totalBefore", total);
        model.addAttribute("totalAfter", total);
        model.addAttribute("taxAmount", taxAmount);
        model.addAttribute("finalAmount", finalAmount);
        model.addAttribute("gst", GST_PERCENTAGE);
        model.addAttribute("plant", new Plant());
        model.addAttribute("plantList", plantService.getAllCattle());
        return "cart";
    }

    @PostMapping("/checkout")
    public String checkout(
            @RequestParam("customerName") String customerName,
            @RequestParam("mobile") String mobile,
            @RequestParam("city") String city,
            @RequestParam(value = "email", required = false) String email,
            HttpSession session,
            Model model
    ) {
        List<Plants> cart = (List<Plants>) session.getAttribute("cart");
        double grandTotal = 0;

        if (cart != null && !cart.isEmpty()) {
            Transaction t = new Transaction();
            t.setReceiptNo("MBA-REC-" + receiptCounter.incrementAndGet());
            t.setCustomerName(customerName);
            t.setMobile(mobile);
            t.setCity(city);
            t.setDate(LocalDate.now());
            t.setDiscount(0);
            t.setGstPercent(GST_PERCENTAGE);
            t.setEmail(email);

            List<TransactionItem> items = new ArrayList<>();

            for (Plants p : cart) {
            	Optional<Plant> dbPlant = repo.findByBreedIgnoreCase(p.getPlantName().trim().toLowerCase());
            	if (dbPlant.isPresent()) {
            	    Plant plantEntity = dbPlant.get();
            	    if (plantEntity.getQty() < p.getQuantity()) {
            	        model.addAttribute("error", "Insufficient stock for " + p.getPlantName());
            	        return reloadCart(model, cart);
            	    }
            	    plantEntity.setQty(plantEntity.getQty() - p.getQuantity());
            	    repo.save(plantEntity);
            	}

                TransactionItem item = new TransactionItem();
                item.setPlantName(p.getPlantName());
                item.setPrice(p.getPrice());
                item.setQuantity(p.getQuantity());
                item.setTotalAmount(p.getTotalAmount());
                item.setTransaction(t);
                item.setSubPlantName(p.getSubPlantName());

                grandTotal += p.getTotalAmount();
                items.add(item);
            }

            double taxAmount = (grandTotal * GST_PERCENTAGE) / 100;
            double finalAmount = grandTotal + taxAmount;

            t.setItems(items);
            t.setTaxAmount(taxAmount);
            t.setTotalAmount(finalAmount);

            String pdfPath = "";
            try {
                pdfPath = PdfGenerator.generateReceipt(
                        t.getReceiptNo(), customerName, mobile, city, cart,
                        GST_PERCENTAGE, taxAmount, 0, finalAmount
                );
                t.setPdfPath(pdfPath);
            } catch (Exception e) {
                e.printStackTrace();
                model.addAttribute("error", "Failed to generate PDF receipt.");
                return "cart";
            }

            transactionRepo.save(t);

            String filename = new File(pdfPath).getName();
            String downloadUrl = "/receipt/pdf/" + filename;
            t.setPdfPath(downloadUrl);
            transactionRepo.save(t);

            String whatsappText = "\uD83C\uDF3F MBA Plantwala Nursery\n" +
                    "Thank you, " + customerName + "!\n" +
                    "Receipt No: " + t.getReceiptNo() + "\n" +
                    "Total Paid: ₹" + finalAmount + "\n" +
                    "Download Receipt: " + downloadUrl;

            String whatsappMessage = URLEncoder.encode(whatsappText, StandardCharsets.UTF_8);

            model.addAttribute("receipt", t.getReceiptNo());
            model.addAttribute("customerName", customerName);
            model.addAttribute("mobile", mobile);
            model.addAttribute("city", city);
            model.addAttribute("email", email);
            model.addAttribute("date", t.getDate());
            model.addAttribute("cartdata", cart);
            model.addAttribute("nurseryName", "MBA Plantwala Nursery");
            model.addAttribute("grandTotal", finalAmount);
            model.addAttribute("taxAmount", taxAmount);
            model.addAttribute("gst", GST_PERCENTAGE);
            model.addAttribute("pdfPath", downloadUrl);
            model.addAttribute("whatsappMessage", whatsappMessage);

            session.removeAttribute("cart");

            return "receipt";
        }

        return "redirect:/mycart/addtocart";
    }

    @GetMapping("/transactions")
    public String viewAllTransactions(Model model) {
        List<Transaction> transactions = transactionRepo.findAllByOrderByDateDesc();
        model.addAttribute("transactions", transactions);
        return "transaction";
    }

    @GetMapping("/transactions/search")
    public String searchTransactions(
            @RequestParam(value = "name", required = false) String name,
            @RequestParam(value = "startDate", required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate startDate,
            @RequestParam(value = "endDate", required = false) @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate endDate,
            Model model
    ) {
        List<Transaction> transactions = transactionRepo.advancedSearch(name, startDate, endDate);
        model.addAttribute("transactions", transactions);
        model.addAttribute("queryName", name);
        model.addAttribute("queryStartDate", startDate);
        model.addAttribute("queryEndDate", endDate);
        return "transaction";
    }
}