package com.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.model.User;
import com.service.UserService;


@Controller
@RequestMapping("/user")
public class UserLoginController {

	@Autowired
	UserService service;
	
	@RequestMapping("/login")
	public ModelAndView login() {
		ModelAndView view = new ModelAndView();
		
		view.setViewName("logIn");
		return view;
	}
	
	@RequestMapping(path = "/loginData", method = RequestMethod.POST)
	public String getLoginData(@RequestParam String email,
							@RequestParam String password,
							Model model
						) {
		
		if (service.logInUser(email, password)) {
			User user = service.getUserByMailAndPwd(email, password);
			
			model.addAttribute("name", user.getName());
			
			return "deshbord";
		}
		else {
			
			model.addAttribute("msg", "invalid mail and password...");
			return "login";
			
		}
	}
}
