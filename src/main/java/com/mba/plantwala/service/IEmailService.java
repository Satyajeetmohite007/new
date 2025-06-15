package com.mba.plantwala.service;

import org.springframework.core.io.FileSystemResource;

public interface IEmailService {
    void sendPasswordResetEmail(String email, String resetLink);
    public void sendEmailWithAttachment(String toEmail, String subject, String body, FileSystemResource attachment);
}
