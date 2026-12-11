package com.configur;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import com.myLogic.MyIntercepter;

@Configuration
public class WebConfig implements WebMvcConfigurer {

	private MyIntercepter intercepter;

	public WebConfig(MyIntercepter intercepter) {
		super();
		this.intercepter = intercepter;
	}
	
	@Override
	public void addInterceptors(InterceptorRegistry registry) {
		
		registry.addInterceptor(intercepter).addPathPatterns("/**");
		
	}
}
