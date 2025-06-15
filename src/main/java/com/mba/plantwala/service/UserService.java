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

	    public User saveUser(User user) {
	        return userRepository.save(user);
	    }

	    public User findUserByUsername(Login login) throws UserNotFoundException {
	        User user = userRepository.findByUsername(login.getUsername());
	        
	        if (user == null) {
	            // Username not found, throw an exception
	            throw new UserNotFoundException("Invalid credentials: Username not found");
	        }

	        String storedPassword = user.getPassword();

	        if (storedPassword == null || !storedPassword.equals(login.getPassword())) {
	            // Password is either null or incorrect
	            throw new UserNotFoundException("Invalid credentials: Incorrect password");
	        }

	        return user;
	    }



		@Override
		public User findUserByUsername(String username) {
			return userRepository.findByUsername(username);
			// TODO Auto-generated method stub 
		}

		@Override
		public Optional<User> findUserByUserId(Integer id) {
			return userRepository.findById(id);
		}


	    // Assuming you're using JPA to interact with the database
	    
	    // A method to find the user by their email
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
	        User user = userRepository.findByEmail(email);
	     
	        return user;
	    }
	    // A method to generate a password reset token
	    @Override
	    public String generatePasswordResetToken(User user) {
	        // Generate a unique token (for example, using UUID)
	        String token = UUID.randomUUID().toString();
	        token=token.toLowerCase();
	        // Store the token in the user's record or in a separate table (you might need to store it in the database)
	        // Assuming you have a `resetToken` field in the `User` entity to store the token
	        user.setResetToken(token);
	        userRepository.save(user);  // Save user with the new token
	        
	        return token;
	    }

	    // A method to validate the password reset token
	    @Override
	    public boolean validatePasswordResetToken(String token) {
	        // Check if the token exists in the user record
	        User user = userRepository.findByResetToken(token);
	        
	        if (user == null) {
	            return false;  // Token is invalid or expired
	        }
	        
	        return true;  // Valid token
	    }

	    // A method to reset the user's password

	    // Other methods...

	    @Override
	    public boolean resetPassword(String token, String newPassword) {
	        // Find the user by reset token
	        User user = userRepository.findByResetToken(token);
	        
	        if (user == null) {
	            return false;  // Invalid token, reset failed
	        }
	        
	        // Encode the new password

	        // Set the encoded password and clear the reset 
	        user.setResetToken(null);  // Clear the reset token
	        user.setPassword(newPassword);
	        userRepository.save(user);  // Save the updated user
	        
	        return true;  // Password reset successful
	    }
	    // 1. Fetch all users
	    @Override
	    public List<User> getAllUsers() {
	        return userRepository.findAll(); // This fetches all users from the database
	    }

	    // 2. Fetch user by ID
	    @Override
	    public User getUserById(Integer id) {
	        Optional<User> user = userRepository.findById(id);
	        return user.orElse(null); // Returns null if the user is not found
	    }

	    // 3. Delete user by ID
	    @Override
	    public void deleteUser(Integer id) {
	        userRepository.deleteById(id); // Deletes the user with the given ID
	    }

	    // 4. Block user by ID
	    @Override
	    public void blockUser(Integer id) {
	        User user = getUserById(id);
	        if (user != null) {
	            user.setStatus("Blocked"); // Assuming 'status' is a field in the User model
	            userRepository.save(user); // Save the updated user back to the database
	        }
	    }

	    // 5. Unblock user by ID
	    @Override
	    public void unblockUser(Integer id) {
	        User user = getUserById(id);
	        if (user != null) {
	            user.setStatus("Active"); // Assuming 'status' is a field in the User model
	            userRepository.save(user); // Save the updated user back to the database
	        }
	    }
	    public void promoteToAdmin(Integer id) {
	        User user = userRepository.findById(id).orElse(null);
	        if (user != null) {
	            user.setRole(Role.ADMIN);
	            userRepository.save(user);
	        }
	    }

}
