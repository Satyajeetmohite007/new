package com.mba.plantwala.exception;

public class PlantNotFoundException  extends RuntimeException {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	PlantNotFoundException(){}
	public PlantNotFoundException(String msg){
		super(msg);
	}

}