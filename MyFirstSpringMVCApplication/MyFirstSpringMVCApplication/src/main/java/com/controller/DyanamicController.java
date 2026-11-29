package com.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class DyanamicController {

//	@RequestMapping("/dynamic")
//	public String dyanamicData(Model model) {
//		
//		model.addAttribute("Name", "Kumar");
//		model.addAttribute("Id", 102);
//		
//		return "dynamic";			
//				
//	}
	
	@RequestMapping("/dynamic")
	public ModelAndView dyanamicData() {
		
			ModelAndView view = new ModelAndView();
			
			view.addObject("name", "Rahul");
			view.addObject("id", 1002);
			
			return view;
				
	}
}
