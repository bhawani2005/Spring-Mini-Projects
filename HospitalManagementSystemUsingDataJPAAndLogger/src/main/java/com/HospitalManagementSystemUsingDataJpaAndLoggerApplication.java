package com;

import java.util.Optional;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.persistence.autoconfigure.EntityScan;
import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.Bean;

import com.entity.Doctor;
import com.service.DoctorService;

@SpringBootApplication
@EntityScan(basePackages = {"com.entity"})
public class HospitalManagementSystemUsingDataJpaAndLoggerApplication {

	private final DoctorService doctorService;

	HospitalManagementSystemUsingDataJpaAndLoggerApplication(DoctorService doctorService) {
		this.doctorService = doctorService;
	}

	public static void main(String[] args) {
		ApplicationContext context = 
		SpringApplication.run(HospitalManagementSystemUsingDataJpaAndLoggerApplication.class, args);
		
		DoctorService service = context.getBean("doctorService", DoctorService.class);
		
		// Doctor 1
        Doctor d1 = new Doctor();
        d1.setName("Dr. Rahul Sharma");
        d1.setSpecialization("Cardiologist");
        d1.setExperience(12);
        d1.setConsultationFee(800);
        d1.setHospitalName("Apollo Hospital");
        d1.setCity("Hyderabad");

        // Doctor 2
        Doctor d2 = new Doctor();
        d2.setName("Dr. Priya Singh");
        d2.setSpecialization("Dermatologist");
        d2.setExperience(8);
        d2.setConsultationFee(600);
        d2.setHospitalName("Yashoda Hospital");
        d2.setCity("Hyderabad");

        // Doctor 3
        Doctor d3 = new Doctor();
        d3.setName("Dr. Amit Kumar");
        d3.setSpecialization("Neurologist");
        d3.setExperience(15);
        d3.setConsultationFee(1000);
        d3.setHospitalName("Fortis Hospital");
        d3.setCity("Bangalore");

        // Doctor 4
        Doctor d4 = new Doctor();
        d4.setName("Dr. Sneha Patel");
        d4.setSpecialization("Orthopedic");
        d4.setExperience(10);
        d4.setConsultationFee(700);
        d4.setHospitalName("Care Hospital");
        d4.setCity("Jamshedpur");
        
        service.insertDoctor(d1);
        service.insertDoctor(d2);
        service.insertDoctor(d3);
        service.insertDoctor(d4);
        Optional<Doctor> op = service.getDoctorByName("rav");
        if(op.isPresent())
        {
           	System.out.println(op);
        }
        else
        {
        	  System.out.println("Not Found.....");
        }
        
	}

}
