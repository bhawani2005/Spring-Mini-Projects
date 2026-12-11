package com.service;

import java.util.HashMap;
import java.util.Map;
import java.util.regex.Pattern;

import org.springframework.stereotype.Service;

import com.model.User;

@Service("registerService")
public class UserServiceImpl implements UserService {

	Map<User, String> userData = new HashMap<User, String>();

	private static final String EMAIL_REGEX = "^(?=.{1,254}$)(?=.{1,64}@)[A-Za-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\\.[A-Za-z0-9!#$%&'*+/=?^_`{|}~-]+)*@"
			+ "(?:[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?\\.)+[A-Za-z]{2,63}$";

	private static final Pattern EMAIL_PATTERN = Pattern.compile(EMAIL_REGEX);

	private static boolean isValid(String email) {
		if (email == null) {
			return false;
		}
		return EMAIL_PATTERN.matcher(email.strip()).matches();
	}

	private static boolean validateUser(User user) {

		if (user != null) {

			if (user.getName() != null && !user.getName().trim().isEmpty() && user.getMail() != null
					&& !user.getMail().trim().isEmpty() && !Character.isWhitespace(user.getGender())
					&& user.getMobileNumber() != 0) {

				if (UserServiceImpl.isValid(user.getMail()) && "MFmf".indexOf(user.getGender()) != -1
						&& (user.getMobileNumber() >= 6000000000L && user.getMobileNumber() <= 9999999999L)) {

					return true;
				}
			}
		}

		return false;
	}

	@Override
	public User getUserByMailAndPwd(String mail, String password) {
		User user = userData.entrySet().stream()
				.filter(e -> e.getKey().getMail().equals(mail) && e.getValue().equals(password)).findFirst()
				.map(e -> e.getKey()).orElse(null);

		return user;
	}

	@Override
	public void registerUser(User user, String password) {
		if (validateUser(user) && (password != null && !password.isEmpty())) {
			userData.put(user, password);
		}
	}

	@Override
	public boolean logInUser(String email, String password) {
		return userData.entrySet().stream()
				.anyMatch(e -> e.getKey().getMail().equals(email) && e.getValue().equals(password));
	}

}
