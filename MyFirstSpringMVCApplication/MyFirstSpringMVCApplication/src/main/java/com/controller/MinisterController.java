package com.controller;

import java.util.LinkedHashMap;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class MinisterController {
	

//	@RequestMapping("/countryMinister")
//	public String printMinister(Model model) {
//		
//		Map<String , String> MinisterDetails = new LinkedHashMap<String, String>();
//		MinisterDetails.put("President", "Droupadi Murmu");
//		MinisterDetails.put("Prime Minister", "Narendra Modi");
//		MinisterDetails.put("Home Minister", "Amit Shah");
//		MinisterDetails.put("Minister of External Affairs", " Dr. S. Jaishankar");
//		MinisterDetails.put("Finance Minister", "Nirmala Sitharaman");
//		MinisterDetails.put("Defence Minister", "Rajnath Singh");
//		MinisterDetails.put("Education Minister", "Pralhad Joshi");
//		MinisterDetails.put("Minister of Road Transport and Highways", " Nitin Gadkari");
//		MinisterDetails.put("Railways Minister", "Ashwini Vaishnaw");
//		MinisterDetails.put("Agriculture & Farmers Welfare Minister", "Shivraj Singh Chouhan");
//		
//		model.addAttribute("ministers", MinisterDetails);
//		return "country";
//	}
	
	@RequestMapping("/countryMinister")
	public ModelAndView printMinister() {
		
		Map<String , String> ministerDetails = new LinkedHashMap<String, String>();
		ministerDetails.put("President", "Droupadi Murmu");
		ministerDetails.put("Prime Minister", "Narendra Modi");
		ministerDetails.put("Home Minister", "Amit Shah");
		ministerDetails.put("Minister of External Affairs", " Dr. S. Jaishankar");
		ministerDetails.put("Finance Minister", "Nirmala Sitharaman");
		ministerDetails.put("Defence Minister", "Rajnath Singh");
		ministerDetails.put("Education Minister", "Pralhad Joshi");
		ministerDetails.put("Minister of Road Transport and Highways", " Nitin Gadkari");
		ministerDetails.put("Railways Minister", "Ashwini Vaishnaw");
		ministerDetails.put("Agriculture & Farmers Welfare Minister", "Shivraj Singh Chouhan");
		
		ModelAndView view = new ModelAndView();
		
		view.addObject("ministers", ministerDetails);
		
		view.setViewName("country");
		return view;
	}
}
