package com.mba.plantwala.repository;

import java.time.LocalDate;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.mba.plantwala.model.Transaction;

public interface TransactionRepository extends JpaRepository<Transaction, String> {

	List<Transaction> findAllByOrderByDateDesc();
	
	@Query("SELECT t FROM Transaction t WHERE " +
		       "(:name IS NULL OR LOWER(t.customerName) LIKE LOWER(CONCAT('%', :name, '%'))) AND " +
		       "(:startDate IS NULL OR t.date >= :startDate) AND " +
		       "(:endDate IS NULL OR t.date <= :endDate) " +
		       "ORDER BY t.date DESC")
		List<Transaction> advancedSearch(
		        @Param("name") String name,
		        @Param("startDate") LocalDate startDate,
		        @Param("endDate") LocalDate endDate
		);
}
