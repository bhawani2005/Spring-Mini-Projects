package com.Controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;

import com.Model.FlightModel;

@Controller
public class FlightController {

	@RequestMapping("/flight")
	public String flight() {
		
		return "flight";
	}
	
	@RequestMapping("/flightData")
	public String flightData(@ModelAttribute FlightModel data,Model model) {
		
		model.addAttribute("successTitle", "Flight Booking");
		model.addAttribute("successMessage", "Flight booked successfully");
		
		return "success";
	}
}
