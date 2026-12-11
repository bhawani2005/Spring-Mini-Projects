package com.service;

import com.model.User;

public interface UserService {
	
	void registerUser(User user, String password);
	
	boolean logInUser(String email, String password);
	
	public User getUserByMailAndPwd(String mail, String password);
}
