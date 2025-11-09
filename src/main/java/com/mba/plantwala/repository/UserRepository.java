package com.mba.plantwala.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.mba.plantwala.model.Role;
import com.mba.plantwala.model.User;

public interface UserRepository extends JpaRepository<User, Integer> {
    User findByUsername(String username);
    Optional<User> findById(Integer id);
	User findByEmail(String email);
	User findByResetToken(String resetToken);
	List<User> findByRole(Role role);

}
