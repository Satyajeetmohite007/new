package com.mba.plantwala.exception;

public class UserNotFoundException extends Exception{
	private static final long serialVersionUID = 1L;
	
	UserNotFoundException(){
		}
	public UserNotFoundException(String msg){
	super(msg);
	}
}
