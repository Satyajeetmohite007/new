package com.mba.plantwala.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.mba.plantwala.exception.UserNotFoundException;
import com.mba.plantwala.model.User;
import com.mba.plantwala.service.IUserService;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private IUserService userService;

    // Admin Dashboard
    @GetMapping("/dashboard")
    public String dashboard() {
        return "admin_dashboard";
    }

    // ======== USERS SECTION ========

    // Show all users
    @GetMapping("/users")
    public String listUsers(Model model) {
        List<User> users = userService.getAllUsers();
        model.addAttribute("users", users);
        return "admin_users";
    }

    // Edit user form
    @GetMapping("/users/edit/{id}")
    public String editUser(@PathVariable Integer id, Model model, RedirectAttributes redirectAttributes) {
        try {
            User user = userService.getUserById(id);
            model.addAttribute("user", user);
            return "edit_user";
        } catch (UserNotFoundException e) {
            redirectAttributes.addFlashAttribute("error", "User not found");
            return "redirect:/admin/users";
        }
    }

    // Update user details
    @PostMapping("/users/update")
    public String updateUser(@ModelAttribute User user, RedirectAttributes redirectAttributes) {
        try {
            userService.updateUserDetails(user);
            redirectAttributes.addFlashAttribute("message", "User updated successfully");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to update user");
        }
        return "redirect:/admin/users";
    }

    // Update user role only
    @PostMapping("/users/updateRole")
    public String updateRole(@RequestParam Integer userId, @RequestParam String role, RedirectAttributes redirectAttributes) {
        try {
            userService.updateUserRole(userId, role);
            redirectAttributes.addFlashAttribute("message", "User role updated successfully");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to update role");
        }
        return "redirect:/admin/users";
    }

    // Delete user
    @GetMapping("/users/delete/{id}")
    public String deleteUser(@PathVariable Integer id, RedirectAttributes redirectAttributes) {
        try {
            userService.deleteUser(id);
            redirectAttributes.addFlashAttribute("message", "User deleted successfully");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to delete user");
        }
        return "redirect:/admin/users";
    }

    // ======== CUSTOMERS SECTION ========

    // Show only customers
    @GetMapping("/customers")
    public String listCustomers(Model model) {
        List<User> customers = userService.getUsersByRole("CUSTOMER");  // Adjust role name as needed
        model.addAttribute("customers", customers);
        return "admin_customers";
    }

    // Edit customer
    @GetMapping("/customers/edit/{id}")
    public String editCustomer(@PathVariable Integer id, Model model, RedirectAttributes redirectAttributes) {
        try {
            User user = userService.getUserById(id);
            model.addAttribute("user", user);
            return "edit_customer";
        } catch (UserNotFoundException e) {
            redirectAttributes.addFlashAttribute("error", "Customer not found");
            return "redirect:/admin/customers";
        }
    }

    
    // Update customer
    @PostMapping("/customers/update")
    public String updateCustomer(@ModelAttribute User user, RedirectAttributes redirectAttributes) {
        try {
            userService.updateUserDetails(user);
            redirectAttributes.addFlashAttribute("message", "Customer updated successfully");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to update customer");
        }
        return "redirect:/admin/customers";
    }

    // Delete customer
    @GetMapping("/customers/delete/{id}")
    public String deleteCustomer(@PathVariable Integer id, RedirectAttributes redirectAttributes) {
        try {
            userService.deleteUser(id);
            redirectAttributes.addFlashAttribute("message", "Customer deleted successfully");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to delete customer");
        }
        return "redirect:/admin/customers";
    }

    // Block/Unblock customer (toggle status)
    @PostMapping("/customers/block/{id}")
    public String blockUnblockCustomer(@PathVariable Integer id, RedirectAttributes redirectAttributes) {
        try {
            User user = userService.getUserById(id);
            if ("Blocked".equalsIgnoreCase(user.getStatus())) {
                user.setStatus("Active");
            } else {
                user.setStatus("Blocked");
            }
            userService.updateUserDetails(user);
            redirectAttributes.addFlashAttribute("message", "Customer status updated successfully");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Failed to update customer status");
        }
        return "redirect:/admin/customers";
    }
}
