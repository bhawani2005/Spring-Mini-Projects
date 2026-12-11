package com.myLogic;

import org.jspecify.annotations.Nullable;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;
import org.springframework.web.servlet.ModelAndView;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@Component
public class MyIntercepter implements HandlerInterceptor {

	@Override
	public boolean preHandle(HttpServletRequest request, 
			HttpServletResponse response, 
			Object handler)
			throws Exception {
		
		System.out.println("1. PreHandle Method");
		System.out.println("Request url: "+request.getRequestURL());
//		Thread.sleep(3000);
		
		return true;
	}
	
	@Override
	public void postHandle(HttpServletRequest request, 
			HttpServletResponse response, 
			Object handler,
			@Nullable ModelAndView modelAndView) 
					throws Exception {
		
		System.out.println("2. PostHandle Method");
		System.out.println("Between Controller and view.");
//		Thread.sleep(3000);
	}
	
	@Override
	public void afterCompletion(HttpServletRequest request, 
			HttpServletResponse response, 
			Object handler,
			@Nullable Exception ex) 
					throws Exception {

		System.out.println("3. AfterCompletion Method");
		System.out.println("After Execution completed.");
//		Thread.sleep(3000);
	}
}
