package com.service;

import java.util.Optional;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.entity.Doctor;
import com.exception.DoctorException;
import com.repository.DoctorRepository;

@Service
public class DoctorService {

	private static final Logger logger = 
			LoggerFactory.getLogger(DoctorService.class);
	
	@Autowired
	private DoctorRepository repository;
	
	public void insertDoctor(Doctor doctor) {
		repository.save(doctor);
	}
	
	public Optional<Doctor> getDoctorByName(String name) {
		 return repository.findDoctorByName(name);	 
		 
	}
}
