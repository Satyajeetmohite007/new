package com.mba.plantwala.service;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mba.plantwala.dto.Login;
import com.mba.plantwala.exception.UserNotFoundException;
import com.mba.plantwala.model.Role;
import com.mba.plantwala.model.User;
import com.mba.plantwala.repository.UserRepository;

@Service
public class UserService implements IUserService {

    @Autowired
    private UserRepository userRepository;

    @Override
    public User saveUser(User user) {
        return userRepository.save(user);
    }

    @Override
    public User findUserByUsername(Login login) throws UserNotFoundException {
        User user = userRepository.findByUsername(login.getUsername());

        if (user == null) {
            throw new UserNotFoundException("Invalid credentials: Username not found");
        }

        String storedPassword = user.getPassword();
        if (storedPassword == null || !storedPassword.equals(login.getPassword())) {
            throw new UserNotFoundException("Invalid credentials: Incorrect password");
        }

        return user;
    }

    @Override
    public User findUserByUsername(String username) {
        return userRepository.findByUsername(username);
    }

    @Override
    public Optional<User> findUserByUserId(Integer id) {
        return userRepository.findById(id);
    }

    @Override
    public User findUserByEmail(String email) throws UserNotFoundException {
        User user = userRepository.findByEmail(email);
        if (user == null) {
            throw new UserNotFoundException("No account found with that email.");
        }
        return user;
    }

    @Override
    public User findByEmail(String email) {
        return userRepository.findByEmail(email);
    }

    @Override
    public String generatePasswordResetToken(User user) {
        String token = UUID.randomUUID().toString().toLowerCase();
        user.setResetToken(token);
        userRepository.save(user);
        return token;
    }

    @Override
    public boolean validatePasswordResetToken(String token) {
        User user = userRepository.findByResetToken(token);
        return user != null;
    }

    @Override
    public boolean resetPassword(String token, String newPassword) {
        User user = userRepository.findByResetToken(token);
        if (user == null) return false;

        user.setPassword(newPassword); // ⚠️ Later you should hash the password here
        user.setResetToken(null);
        userRepository.save(user);
        return true;
    }

    @Override
    public List<User> getAllUsers() {
        return userRepository.findAll();
    }

    @Override
    public User getUserById(Integer id) {
        return userRepository.findById(id).orElse(null);
    }

    @Override
    public void deleteUser(Integer id) {
        userRepository.deleteById(id);
    }

    @Override
    public void blockUser(Integer id) {
        User user = getUserById(id);
        if (user != null) {
            user.setStatus("Blocked");
            userRepository.save(user);
        }
    }

    @Override
    public void unblockUser(Integer id) {
        User user = getUserById(id);
        if (user != null) {
            user.setStatus("Active");
            userRepository.save(user);
        }
    }

    @Override
    public void promoteToAdmin(Integer id) {
        User user = getUserById(id);
        if (user != null) {
            user.setRole(Role.ADMIN);
            userRepository.save(user);
        }
    }

    // --- New methods for AdminController ---
    @Override
    public void updateUserDetails(User user) {
        User existingUser = getUserById(user.getId());
        if (existingUser != null) {
            existingUser.setUsername(user.getUsername());
            existingUser.setEmail(user.getEmail());
            existingUser.setPhoneNumber(user.getPhoneNumber());
            existingUser.setStatus(user.getStatus());
            existingUser.setRole(user.getRole());
            // ❌ DO NOT update password here
            userRepository.save(existingUser);
        }
    }


    @Override
    public List<User> getUsersByRole(String role) {
        Role roleEnum = Role.valueOf(role.toUpperCase());

        List<User> allUsers = userRepository.findAll();
        List<User> result = userRepository.findByRole(roleEnum);

        return result;
    }


    @Override
    public void updateUserRole(Integer userId, String role) {
        User user = getUserById(userId);
        if (user != null) {
            if ("ADMIN".equalsIgnoreCase(role)) {
                user.setRole(Role.ADMIN);
            } else {
                user.setRole(Role.USER);
            }
            userRepository.save(user);
        }
    }
}
