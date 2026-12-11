package com.service;

import java.util.LinkedList;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.stereotype.Service;

import com.model.User;

@Service
public class UserService {

	private List<User> userValues = new LinkedList<User>();

	public void registerData(User user) {
		User userData = new User();
		userData.setName(user.getName());
		userData.setEmail(user.getEmail());
		userData.setPassword(user.getPassword());
		userData.setMobileNumber(user.getMobileNumber());
		userData.setGender(user.getGender());
		userData.setDateOfBirth(user.getDateOfBirth());
		userData.setAddress(user.getAddress());
		userData.setCity(user.getCity());
		userData.setState(user.getState());
		userData.setCountry(user.getCountry());

		userValues.add(userData);
	}

	public List<String> getAllUser() {
		return userValues.stream()
				.map(u -> u.getName())
				.collect(Collectors.toList());
	}

	public User getUser(String name) {
		return userValues.stream()
				.filter(u -> u.getName().equalsIgnoreCase(name))
				.findFirst()
				.orElse(null);
	}
}
