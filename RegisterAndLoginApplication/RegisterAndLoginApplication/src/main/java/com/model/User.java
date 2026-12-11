package com.model;

public class User {

	private String name;
	private String mail;
	private long mobileNumber;
	private char gender;
	
	public User() {
		super();
	}

	public User(String name, String mail, long mobileNumber, char gender) {
		super();
		this.name = name;
		this.mail = mail;
		this.mobileNumber = mobileNumber;
		this.gender = gender;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getMail() {
		return mail;
	}

	public void setMail(String mail) {
		this.mail = mail;
	}

	public long getMobileNumber() {
		return mobileNumber;
	}

	public void setMobileNumber(long mobileNumber) {
		this.mobileNumber = mobileNumber;
	}

	public char getGender() {
		return gender;
	}

	public void setGender(char gender) {
		this.gender = gender;
	}

	@Override
	public String toString() {
		return "User [name=" + name + ", mail=" + mail + ", mobileNumber=" + mobileNumber + ", gender=" + gender + "]";
	}
	
}
