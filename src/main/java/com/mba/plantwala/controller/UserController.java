package com.mba.plantwala.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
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
    public String showWelcome(HttpServletRequest request,Model model,RedirectAttributes redirectAttributes) {
    	List<Plant> cattle=cattleService.getAllCattle();
    	Integer id=(Integer) request.getAttribute("user_id");
    	User user=(User) redirectAttributes.getAttribute("user");
    	model.addAttribute("user",user);
        model.addAttribute("cattle", cattle);
        return "welcome";
    }

    @PostMapping("/register")
    public String registerUser(@ModelAttribute User user, RedirectAttributes redirectAttributes) {
     
            // Check if the user is already registered
            User existingUser = userService.findByEmail(user.getEmail());
            User existing=userService.findUserByUsername(user.getUsername());
            if (existingUser != null || existing!=null) {
                // User with this email already exists, redirect with message
                redirectAttributes.addFlashAttribute("registered", "You are already registered if not then try with different username and email");
                return "redirect:/register";
            }

            // If user does not exist, set the role and save the new user
            user.setRole(Role.USER);
            userService.saveUser(user);
            redirectAttributes.addAttribute("success","Registration successfull!");
            // Redirect to the login page after successful registration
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
            
            if (user.getRole() == Role.ADMIN) {
                return "redirect:/admin/dashboard";  // Redirect to Admin's page
            }
            else {
            return "redirect:/welcome";
            }
        } catch (UserNotFoundException ex) {
            redirectAttributes.addFlashAttribute("error", "Invalid username or password");
            return "redirect:/login";
        }
        
    }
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

}


