package com.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.entity.Student;
import com.repository.StudentRepository;

import lombok.extern.slf4j.Slf4j;

@Service
@Slf4j
public class StudentService {

	@Autowired
	private StudentRepository repository;
	
	public StudentService(StudentRepository repository) {
		super();
		this.repository = repository;
	}

	public void insertData(Student student) {
		repository.save(student);
		log.info("Student Data Submmited.");
		
	}
	
	public List<Student> getAllStudent(){
		return repository.findAll();
		
	}
	
	public Optional<Student> getStudent(int id) {
		return repository.findById(id);
	}
	
	public Student updateStudent(Student student) {
		return repository.save(student);
	}
	
	public void deleteStudent(int id) {
		repository.deleteById(id);
		log.info("Student Data Deleted.");
	}
}
