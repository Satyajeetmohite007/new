package com.mba.plantwala.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;

import jakarta.mail.MessagingException;
import jakarta.mail.internet.MimeMessage;
import org.springframework.core.io.FileSystemResource;

@Service
public class EmailService implements IEmailService{


	 	@Autowired
	    private JavaMailSender javaMailSender;
	 	
	 	@Override
	 	public void sendEmailWithAttachment(String toEmail, String subject, String body, FileSystemResource attachment) {
	 	    MimeMessage message = javaMailSender.createMimeMessage();

	 	    try {
	 	        MimeMessageHelper helper = new MimeMessageHelper(message, true);
	 	        helper.setFrom("objectorientedprg2021@gmail.com");
	 	        helper.setTo(toEmail);
	 	        helper.setSubject(subject);
	 	        helper.setText(body, true); // true = HTML format

	 	        helper.addAttachment(attachment.getFilename(), attachment);

	 	        javaMailSender.send(message);
	 	    } catch (MessagingException e) {
	 	        e.printStackTrace(); // You can improve this with better logging or error handling
	 	    }
	 	}

	    @Override
	    public void sendPasswordResetEmail(String email, String resetLink) {
	    	MimeMessage message = javaMailSender.createMimeMessage();
	        try {
	            MimeMessageHelper helper = new MimeMessageHelper(message, true);
	            helper.setFrom("objectorientedprg2021@gmail.com");
	            helper.setTo(email);
	            helper.setSubject("Password Reset Request");
	            helper.setText("<p>You requested a password reset. Click the link below to reset your password:</p>" +
	                    "<a href=\"" + resetLink + "\">Reset Password</a>", true);
	            javaMailSender.send(message);
	        } catch (MessagingException e) {
	            e.printStackTrace();  // Log or handle the exception as needed
	        }
	    } 
}
