package com.mba.plantwala.controller;


import jakarta.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.mba.plantwala.model.Plant;
import com.mba.plantwala.model.Role;
import com.mba.plantwala.model.User;
import com.mba.plantwala.service.IPlantService;
import com.mba.plantwala.service.IUserService;

import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private IUserService userService;
    
    @Autowired
    private IPlantService CattleService;
    
//    @GetMapping("/users")
//    public String viewUsers(HttpServletRequest request, Model model) {
//        User loggedInUser = (User) request.getSession().getAttribute("user"); // Get logged-in user from session
//        
//        // Check if the logged-in user is an Admin
//        if (loggedInUser == null || !"Admin".equals(loggedInUser.getRole().getRoleName())) {
//            return "redirect:/login";  // Redirect to login page if the user is not an admin
//        }
//        
//        // Fetch all users from the user service
//        model.addAttribute("users", userService.getAllUsers());
//        
//        // Return the view for displaying the list of users
//        return "admin/user_list";  // JSP page for displaying users
//    }
    // 1. Show a list of all users
    @GetMapping("/dashboard")
    public String showDahboard(RedirectAttributes redirectAttributes,Model model) {
    	List<Plant> cattleList=CattleService.getAllCattle();
    	List<User> userList=userService.getAllUsers();
    	
    	model.addAttribute("cattleList",cattleList);
    	model.addAttribute("userList",userList);
        return "dashboard";
    }
    
    @GetMapping("/view")
    public String viewCattle(RedirectAttributes redirectAttributes,Model model) {
    	String a = (String) model.asMap().get("registered");
    	List<Plant> cattleList=CattleService.getAllCattle();
    	List<User> userList=userService.getAllUsers();
    	model.addAttribute("cattleList",cattleList);
    	model.addAttribute("userList",userList);
        return "viewallcattleinfo";
    }
    
    @GetMapping("/add")
    public String showRegisterForm(RedirectAttributes redirectAttributes,Model model) {
    	String a = (String) model.asMap().get("registered");
    	model.addAttribute("registered",a);
        return "addregister";
    }
    
    @PostMapping("/add")
    public String registerUser(@ModelAttribute User user, RedirectAttributes redirectAttributes) {
     
            // Check if the user is already registered
            User existingUser = userService.findByEmail(user.getEmail());
            
            if (existingUser != null) {
                // User with this email already exists, redirect with message
                redirectAttributes.addFlashAttribute("registered", "this email ID user is already registered. Please provide another email.");
                return "redirect:admin/add";
            }

            // If user does not exist, set the role and save the new user
            user.setRole(Role.ADMIN);
            userService.saveUser(user);

            // Redirect to the login page after successful registration
            return "redirect:/admin/dashboard";

    }
    
    
    
    
    
    @GetMapping("/users")
    public String listUsers(Model model) {
        List<User> users = userService.getAllUsers();
        model.addAttribute("users", users);
        return "user_list";  // View for listing users
    }

    // 2. Show the form to edit a user
    @GetMapping("/edit/{id}")
    public String editUser(@PathVariable("id") Integer id, Model model) {
        User user = userService.getUserById(id);
        if (user == null) {
            model.addAttribute("error", "User not found");
            return "redirect:/admin/users";
        }
        model.addAttribute("user", user);
        return "user_edit";  // View for editing user details
    }

    // 3. Handle user edit form submission
    @PostMapping("/edit/{id}")
    public String updateUser(@PathVariable("id") Integer id, @ModelAttribute User user, RedirectAttributes redirectAttributes) {
        try {
            user.setId(id);
            userService.saveUser(user);  // Save updated user
            redirectAttributes.addFlashAttribute("message", "User updated successfully");
            return "redirect:/admin/users";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to update user");
            return "redirect:/admin/edit/" + id;
        }
    }

    // 4. Handle user deletion
    @GetMapping("/delete/{id}")
    public String deleteUser(@PathVariable("id") Integer id, RedirectAttributes redirectAttributes) {
        try {
            userService.deleteUser(id);
            redirectAttributes.addFlashAttribute("message", "User deleted successfully");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to delete user");
        }
        return "redirect:/admin/users";
    }

    // 5. Add additional actions like blocking/unblocking users (if applicable)
    @GetMapping("/block/{id}")
    public String blockUser(@PathVariable("id") Integer id, RedirectAttributes redirectAttributes) {
        try {
            userService.blockUser(id);
            redirectAttributes.addFlashAttribute("message", "User blocked successfully");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to block user");
        }
        return "redirect:/admin/users";
    }

    @GetMapping("/unblock/{id}")
    public String unblockUser(@PathVariable("id") Integer id, RedirectAttributes redirectAttributes) {
        try {
            userService.unblockUser(id);
            redirectAttributes.addFlashAttribute("message", "User unblocked successfully");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to unblock user");
        }
        return "redirect:/admin/users";
    }
    
    @GetMapping("/deletecattle/{id}")
    public String deleteCattle(@PathVariable("id") Integer id, RedirectAttributes redirectAttributes) {
        try {
            CattleService.deleteCattle(id);
            redirectAttributes.addFlashAttribute("message", "Cattle deleted successfully");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to delete Cattle");
        }
        return "redirect:/admin/view";
    }
    @GetMapping("/vieww")
    public String viewUserCattle(@RequestParam ("id") Integer id,RedirectAttributes redirectAttributes,Model model) {
    	User userList=userService.getUserById(id);
    	model.addAttribute("username",userList.getUsername());
    	model.addAttribute("phone",userList.getPhoneNumber());
    	model.addAttribute("cattleList", userList.getCattleList());
        return "detail";
    }
}
