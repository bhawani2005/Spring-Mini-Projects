package com.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.model.User;
import com.service.UserServiceImpl;

@Controller
@RequestMapping("/user")
public class UserRegisterController {
	
	@Autowired
	//@Qualifier("registerService")
	UserServiceImpl service;
	
	@RequestMapping("/register")
	public ModelAndView register() {
		ModelAndView view = new ModelAndView();
		
		view.setViewName("register");
		
		return view;
	}
	
	@RequestMapping(path = "/registerData", method = RequestMethod.POST)
	public String getData(@RequestParam String name, 
						@RequestParam String email,
						@RequestParam String mobile,
						@RequestParam String gender,
						@RequestParam String password,
						Model model
			) {
		
		User user = new User(name, email, Long.parseLong(mobile), gender.charAt(0));
		
		service.registerUser(user, password);
		
		model.addAttribute("name", name);
		
		return "registerSuccess";
	}
}
