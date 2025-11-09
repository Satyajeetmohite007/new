package com.mba.plantwala.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.mba.plantwala.dto.Login;
import com.mba.plantwala.exception.UserNotFoundException;
import com.mba.plantwala.model.Plant;
import com.mba.plantwala.model.Role;
import com.mba.plantwala.model.User;
import com.mba.plantwala.service.IEmailService;
import com.mba.plantwala.service.IPlantService;
import com.mba.plantwala.service.IUserService;

import jakarta.servlet.http.HttpServletRequest;

@Controller
@RequestMapping
public class UserController {
	
	
	@Autowired
    private IEmailService emailService;
	
    @Autowired
    private IUserService userService;
    
    @Autowired
    private IPlantService cattleService;

    @GetMapping("/register")
    public String showRegisterForm(RedirectAttributes redirectAttributes,Model model) {
    	String a = (String) model.asMap().get("registered");
    	model.addAttribute("registered",a);
        return "register";
    }
    
    @GetMapping("/home")
    public String showHome() {
        return "index";
    }


    @GetMapping("/welcome")
    public String showWelcome(HttpServletRequest request, Model model, RedirectAttributes redirectAttributes) {
        List<Plant> cattle = cattleService.getAllCattle();

        // Low stock alert list
        List<Plant> lowStockPlants = cattle.stream()
            .filter(p -> p.getQty() != null && p.getQty() < 10)
            .toList();

        Integer id = (Integer) request.getAttribute("user_id");
        User user = (User) redirectAttributes.getAttribute("user");

        model.addAttribute("user", user);
        model.addAttribute("cattle", cattle);
        model.addAttribute("lowStockPlants", lowStockPlants); // Add to model

        return "welcome";
    }
    
    @GetMapping("/welcomeCust")
    public String showWelcomeCust(HttpServletRequest request, Model model, RedirectAttributes redirectAttributes) {
        List<Plant> cattle = cattleService.getAllCattle();

        // Low stock alert list
        List<Plant> lowStockPlants = cattle.stream()
            .filter(p -> p.getQty() != null && p.getQty() < 10)
            .toList();

        Integer id = (Integer) request.getAttribute("user_id");
        User user = (User) redirectAttributes.getAttribute("user");

        model.addAttribute("user", user);
        model.addAttribute("cattle", cattle);
        model.addAttribute("lowStockPlants", lowStockPlants); // Add to model

        return "customerwelcome";
    }


    @PostMapping("/register")
    public String registerUser(@ModelAttribute User user,
                               @RequestParam("role") String role,
                               RedirectAttributes redirectAttributes) {

        // Duplicate checks
        User existingUser = userService.findByEmail(user.getEmail());
        User existing = userService.findUserByUsername(user.getUsername());
        if (existingUser != null || existing != null) {
            redirectAttributes.addFlashAttribute("registered",
                    "You are already registered. Please try with a different username or email.");
            return "redirect:/register";
        }

        // Set role explicitly from request param
        try {
            user.setRole(Role.valueOf(role.toUpperCase()));  // CUSTOMER / USER
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("registered", "Invalid role selected.");
            return "redirect:/register";
        }

        // Status default
        if (user.getStatus() == null || user.getStatus().isBlank()) {
            user.setStatus("ACTIVE");
        }

        // Phone validation
        if (user.getPhoneNumber() != null) {
            user.setPhoneNumber(user.getPhoneNumber().trim());
            if (user.getPhoneNumber().length() != 10) {
                redirectAttributes.addFlashAttribute("registered", "Phone number must be 10 digits!");
                return "redirect:/register";
            }
        }

        // Reset token can stay null unless DB disallows
        if (user.getResetToken() == null) {
            user.setResetToken(null);
        }

        // Encode password before saving (uncomment if you have passwordEncoder bean)
        // user.setPassword(passwordEncoder.encode(user.getPassword()));

        // Save user
        userService.saveUser(user);

        redirectAttributes.addFlashAttribute("success", "Registration successful!");
        return "redirect:/login";
    }






    @GetMapping("/login")
    public String showLoginForm(RedirectAttributes redirectAttributes,Model model) {
        String error = (String) model.asMap().get("error");
        String msg = (String) model.asMap().get("success");
        model.addAttribute("error", error);
        model.addAttribute("msg", msg);
        return "login";
    }

    @PostMapping("/login")
    public String loginUser(@ModelAttribute Login login, RedirectAttributes redirectAttributes,Model model,HttpServletRequest request) {
        try {
        	
            User user=userService.findUserByUsername(login);
            request.getSession().setAttribute("user_id", user.getId());
            // Add authentication logic here
            redirectAttributes.addFlashAttribute("user", user);
            request.getSession().setAttribute("role", user.getRole().toString().toLowerCase());



            if (user.getRole() == Role.ADMIN) {
                return "redirect:/admin/dashboard";  // Redirect to Admin's page
            }
            if (user.getRole() == Role.USER) {
            	return "redirect:/welcome";
            }
            else {
            	return "redirect:/welcomeCust";
            }
        } catch (UserNotFoundException ex) {
            redirectAttributes.addFlashAttribute("error", "Invalid username or password");
            return "redirect:/login";
        }
        
    }
    
    
//    @GetMapping("/postLogin")
//    public String postLogin(HttpServletRequest request) {
//        org.springframework.security.core.Authentication auth = 
//            org.springframework.security.core.context.SecurityContextHolder.getContext().getAuthentication();
//        
//        String username = auth.getName(); // get logged-in username
//        User user = userService.findUserByUsername(username);
//
//        request.getSession().setAttribute("user_id", user.getId());
//        request.getSession().setAttribute("user", user); // optional, your welcome pages expect this
//
//        if(user.getRole() == Role.ADMIN) return "redirect:/admin/dashboard";
//        else if(user.getRole() == Role.USER) return "redirect:/welcome";
//        else return "redirect:/welcomeCust";
//    }

    
    
    
    @GetMapping("/logout")
    public String logout(HttpServletRequest request) {
        request.getSession().invalidate();     // invalidate session on logout
        return "redirect:/login";
    }
    
    @GetMapping("/forgot-password")
    public String showForgotPasswordForm() {
        return "forgot_password";  // A simple form for entering the email
    }

    // 2. Handle Forgot Password Request
    @PostMapping("/forgot-password")
    public String handleForgotPassword(@ModelAttribute("email") String email, RedirectAttributes redirectAttributes) {
        try {
            // Check if the user exists
            User user = userService.findUserByEmail(email);
            
            // Generate password reset token (you can use UUID or any other method)
            String token = userService.generatePasswordResetToken(user);
            
            // Send reset email with the token link
            String resetLink = "http://localhost:9090/reset-password?token=" + token;
            emailService.sendPasswordResetEmail(email, resetLink);
            
            redirectAttributes.addFlashAttribute("message", "Password reset link has been sent to your email.");
            return "redirect:/login";
        } catch (UserNotFoundException ex) {
            redirectAttributes.addFlashAttribute("error", "No account found with that email.");
            return "redirect:/forgot-password";
        }
    }

    // 3. Show Reset Password Form (This method is triggered when the user clicks the reset link)
    @GetMapping("/reset-password")
    public String showResetPasswordForm(@RequestParam("token") String token, Model model) {
        // You can validate the token here and show the reset password form
        boolean validToken = userService.validatePasswordResetToken(token);
        if (!validToken) {
            model.addAttribute("error", "Invalid or expired token.");
            return "login";
        }
        model.addAttribute("token", token);
        return "reset_password";  // A form for entering the new password
    }

    // 4. Handle Password Reset
    @PostMapping("/reset-password")
    public String handlePasswordReset(@RequestParam("token") String token, @RequestParam("newPassword") String newPassword, RedirectAttributes redirectAttributes) {
        // Validate the token and reset the password
        boolean resetSuccessful = userService.resetPassword(token, newPassword);
        if (resetSuccessful) {
            redirectAttributes.addFlashAttribute("message", "Your password has been successfully reset.");
            return "redirect:/login";
        } else {
            redirectAttributes.addFlashAttribute("error", "Failed to reset password.");
            return "redirect:/reset-password?token=" + token;
        }
    }
    
    
    @GetMapping("/{role}/profile")
    public String viewProfile(@PathVariable("role") String role, HttpServletRequest request, Model model) throws UserNotFoundException {
        Integer userId = (Integer) request.getSession().getAttribute("user_id");
        if (userId == null) return "redirect:/login";
        
        User user = userService.getUserById(userId);
        model.addAttribute("user", user);
        return "profile";  // JSP name
    }

    @GetMapping("/{role}/edit-profile")
    public String editProfile(@PathVariable("role") String role, HttpServletRequest request, Model model) throws UserNotFoundException {
        Integer userId = (Integer) request.getSession().getAttribute("user_id");
        if (userId == null) return "redirect:/login";

        User user = userService.getUserById(userId);
        model.addAttribute("user", user);
        return "edit_profile";  // JSP name
    }

    @PostMapping("/update-profile")
    public String updateProfile(@ModelAttribute User user, RedirectAttributes redirectAttributes) {
        try {
            userService.updateUserDetails(user);
            redirectAttributes.addFlashAttribute("message", "Profile updated successfully.");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to update profile.");
        }
        return "redirect:/" + user.getRole().toString().toLowerCase() + "/profile";
    }


}


