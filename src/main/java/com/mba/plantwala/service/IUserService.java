package com.mba.plantwala.service;

import java.util.List;
import java.util.Optional;

import com.mba.plantwala.dto.Login;
import com.mba.plantwala.exception.UserNotFoundException;
import com.mba.plantwala.model.User;

public interface IUserService {
	public User saveUser(User user);
	public User findUserByUsername(Login login) throws UserNotFoundException;
	public User findUserByUsername(String username);
	public Optional<User> findUserByUserId(Integer id);
	User findUserByEmail(String email) throws UserNotFoundException;
	String generatePasswordResetToken(User user);
	boolean validatePasswordResetToken(String token);
	boolean resetPassword(String token, String newPassword);
	public List<User> getAllUsers();
	public User getUserById(Integer id) throws UserNotFoundException;
	public void deleteUser(Integer id);
	public void blockUser(Integer id);
	public void unblockUser(Integer id);
	public void promoteToAdmin(Integer id);
	User findByEmail(String email);

	List<User> getUsersByRole(String role);

	// New methods for admin functionality
	void updateUserDetails(User user);
	void updateUserRole(Integer userId, String role);
	
	
}
