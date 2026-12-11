package com.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.entity.Student;
import com.service.StudentService;

@Controller
public class StudentController {

	@Autowired
	private StudentService service;

	public StudentController(StudentService service) {
		super();
		this.service = service;
	}

	@RequestMapping("/")
	public String home() {
		return "home";
	}

	@RequestMapping("/insert")
	public String insert() {
		return "insert";
	}

	@RequestMapping(value = "/save", method = RequestMethod.POST)
	public String getData(@RequestParam String name, 
					@RequestParam String email, 
					@RequestParam String course,
					Model model) {

		Student student = new Student();
		student.setName(name);
		student.setEmail(email);
		student.setCourse(course);

		service.insertData(student);

		model.addAttribute("message", "Student inserted successfully.");

		return "message";
	}

	@RequestMapping("/display")
	public String viewAllStudent(Model model) {

		model.addAttribute("students", service.getAllStudent());
		//System.out.println(service.getAllStudent());

		return "display";
	}
	
	@RequestMapping("/search")
	public String searchPage() {
		return "search";
	}
	
	@RequestMapping("/find")
	public String findStudent(@RequestParam int id, Model model) {
		
		Student student = service.getStudent(id).orElse(null);
		
		model.addAttribute("student", student);
		
		return "search-result";
	}
	
	@RequestMapping("/edit")
	public String editStudent(@RequestParam int id, Model model) {
		Student student = service.getStudent(id).orElse(null);
		
		model.addAttribute("student", student);
		return "update";
	}
	
	@RequestMapping(value = "/update", method = RequestMethod.POST)
	public String updateStudent(@RequestParam int id,
						@RequestParam String name,
						@RequestParam String email,
						@RequestParam String course,
						Model model
			) {
		
		Student student = new Student();
		student.setId(id);
		student.setName(name);
		student.setEmail(email);
		student.setCourse(course);
		
		service.updateStudent(student);
		model.addAttribute("message", "Student updated successfully!");
		
		return "message";
	}
	
	@RequestMapping("/delete")
	public String deleteStudent(@RequestParam int id, Model model) {
		
		service.deleteStudent(id);
		model.addAttribute("message", "Student deleted successfully.");
		
		return "message";
		
	}

}
