package com.exception;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

@ControllerAdvice
public class AppException {

	@ExceptionHandler(exception = NullPointerException.class)
	public String cutNullPointerException(Model model) {
		
		model.addAttribute("message", "Some field is null fill form properly.");
		return "error";
	}
}
