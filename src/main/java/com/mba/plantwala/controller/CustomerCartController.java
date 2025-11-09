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
@RequestMapping("/customer/cart")
public class CustomerCartController {

    @Autowired
    private IPlantService plantService;

    @Autowired
    private PlantRepository repo;

    @Autowired
    private TransactionRepository transactionRepo;

    private final double GST_PERCENTAGE = 0.0;
    private AtomicInteger receiptCounter = new AtomicInteger(5000);

    @GetMapping("/addtocart")
    public String showCart(Model model, HttpSession session) {
        List<Plants> cart = (List<Plants>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();
        model.addAttribute("cartdata", cart);
        model.addAttribute("plantList", plantService.getAllCattle());

        calculateTotals(cart, session, model);
        return "customer_cart";
    }

    @PostMapping("/addtocart")
    public String addToCart(@RequestParam("plantId") Integer plantId,
                            @RequestParam(value = "subPlantName", required = false) String subPlantName,
                            @RequestParam("quantity") Integer quantity,
                            HttpSession session,
                            Model model) {

        List<Plants> cart = (List<Plants>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();

        Optional<Plant> dbPlant = repo.findById(plantId);
        if (dbPlant.isEmpty()) {
            model.addAttribute("error", "Invalid plant selected.");
            return showCart(model, session);
        }

        Plant plantEntity = dbPlant.get();

        if (plantEntity.getQty() < quantity) {
            model.addAttribute("error", "Only " + plantEntity.getQty() + " items available.");
            return showCart(model, session);
        }

        Plants newPlant = new Plants();
        newPlant.setPlantName(plantEntity.getBreed());
        newPlant.setSubPlantName(subPlantName != null ? subPlantName : "");
        newPlant.setQuantity(quantity);
        newPlant.setPrice(plantEntity.getPrice());
        newPlant.setCategory(plantEntity.getCategory());

        cart.add(newPlant);
        session.setAttribute("cart", cart);

        model.addAttribute("cartdata", cart);
        model.addAttribute("plantList", plantService.getAllCattle());

        calculateTotals(cart, session, model);
        return "customer_cart";
    }

    @PostMapping("/remove")
    public String removeItem(@RequestParam("name") String name,
                             @RequestParam("subName") String subName,
                             HttpSession session,
                             Model model) {
        List<Plants> cart = (List<Plants>) session.getAttribute("cart");
        if (cart != null) {
            cart.removeIf(p -> p.getPlantName().equalsIgnoreCase(name)
                    && p.getSubPlantName().equalsIgnoreCase(subName));
        }

        session.setAttribute("cart", cart);
        model.addAttribute("cartdata", cart);
        model.addAttribute("plantList", plantService.getAllCattle());
        calculateTotals(cart, session, model);
        return "customer_cart";
    }

    private void calculateTotals(List<Plants> cart, HttpSession session, Model model) {
        double totalBefore = 0;
        for (Plants p : cart) {
            totalBefore += p.getPrice() * p.getQuantity();
        }

        double discount = 0;
        if (totalBefore > 2000) discount = 10;
        else if (totalBefore > 1000) discount = 5;

        for (Plants p : cart) {
            double orig = p.getPrice() * p.getQuantity();
            double discAmt = orig - (orig * discount / 100.0);
            p.setTotalAmount(Math.round(discAmt * 100.0) / 100.0);
        }

        double totalAfter = cart.stream().mapToDouble(Plants::getTotalAmount).sum();
        double taxAmount = (totalAfter * GST_PERCENTAGE) / 100;
        double finalAmount = totalAfter + taxAmount;

        model.addAttribute("discount", discount);
        model.addAttribute("totalBefore", totalBefore);
        model.addAttribute("totalAfter", totalAfter);
        model.addAttribute("taxAmount", taxAmount);
        model.addAttribute("finalAmount", finalAmount);
        model.addAttribute("gst", GST_PERCENTAGE);
    }

    @PostMapping("/checkout")
    public String checkout(
            @RequestParam("customerName") String customerName,
            @RequestParam("mobile") String mobile,
            @RequestParam("city") String city,
            @RequestParam(value = "email", required = false) String email,
            @RequestParam(value = "paymentDone", required = false) boolean paymentDone,
            HttpSession session,
            Model model
    ) {
        List<Plants> cart = (List<Plants>) session.getAttribute("cart");

        if (!paymentDone) {
            model.addAttribute("error", "Please confirm payment before proceeding.");
            model.addAttribute("cartdata", cart);
            model.addAttribute("plantList", plantService.getAllCattle());
            model.addAttribute("plant", new Plant());
            return "customer_cart";
        }

        if (cart == null || cart.isEmpty()) {
            return "redirect:/customer/cart/addtocart";
        }

        double totalBeforeDiscount = cart.stream()
                .mapToDouble(p -> p.getPrice() * p.getQuantity())
                .sum();

        double discount = 0;
        if (totalBeforeDiscount > 2000) discount = 10;
        else if (totalBeforeDiscount > 1000) discount = 5;

        double discountAmount = totalBeforeDiscount * discount / 100.0;
        double totalAfterDiscount = totalBeforeDiscount - discountAmount;

        double taxAmount = (totalAfterDiscount * GST_PERCENTAGE) / 100.0;
        double finalAmount = totalAfterDiscount + taxAmount;

        // Now we save transaction and update stock
        Transaction t = new Transaction();
        t.setReceiptNo("MBA-REC-" + receiptCounter.incrementAndGet());
        t.setCustomerName(customerName);
        t.setMobile(mobile);
        t.setCity(city);
        t.setDate(LocalDate.now());
        t.setDiscount(discount);
        t.setGstPercent(GST_PERCENTAGE);
        t.setEmail(email);

        List<TransactionItem> items = new ArrayList<>();

        for (Plants p : cart) {
            Optional<Plant> dbPlant = repo.findByBreedIgnoreCase(p.getPlantName().trim().toLowerCase());
            if (dbPlant.isPresent()) {
                Plant plantEntity = dbPlant.get();
                if (plantEntity.getQty() < p.getQuantity()) {
                    model.addAttribute("error", "Insufficient stock for " + p.getPlantName());
                    return "customer_cart";
                }
                // Deduct stock
                plantEntity.setQty(plantEntity.getQty() - p.getQuantity());
                repo.save(plantEntity);
            }

            TransactionItem item = new TransactionItem();
            item.setPlantName(p.getPlantName());
            item.setSubPlantName(p.getSubPlantName());
            item.setQuantity(p.getQuantity());
            item.setPrice(p.getPrice());
            item.setTotalAmount(p.getTotalAmount());
            item.setTransaction(t);
            items.add(item);
        }

        t.setItems(items);
        t.setTaxAmount(taxAmount);
        t.setTotalAmount(finalAmount);

        // Generate PDF
        String pdfPath = "";
        try {
            pdfPath = PdfGenerator.generateReceipt(
                    t.getReceiptNo(), customerName, mobile, city, cart,
                    GST_PERCENTAGE, taxAmount, discount, finalAmount
            );
            t.setPdfPath(pdfPath);
        } catch (Exception e) {
            e.printStackTrace();
            model.addAttribute("error", "Failed to generate PDF receipt.");
            return "customer_cart";
        }

        transactionRepo.save(t);

        // Replace file path with download URL
        String filename = new File(pdfPath).getName();
        String downloadUrl = "/receipt/pdf/" + filename;
        t.setPdfPath(downloadUrl);
        transactionRepo.save(t);

        // WhatsApp message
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
        model.addAttribute("totalAmount", finalAmount);
        model.addAttribute("taxAmount", taxAmount);
        model.addAttribute("gst", GST_PERCENTAGE);
        model.addAttribute("pdfPath", downloadUrl);
        model.addAttribute("whatsappMessage", whatsappMessage);

        session.removeAttribute("cart");

        return "customer_receipt";
    }

}

