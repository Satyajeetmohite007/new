package com.mba.plantwala.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.mba.plantwala.model.TransactionItem;

public interface TransactionItemRepository extends JpaRepository<TransactionItem, Long> {
    List<TransactionItem> findByTransaction_ReceiptNo(String receiptNo);
}
