package com.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import com.entity.Doctor;

@Repository
public interface DoctorRepository extends JpaRepository<Doctor, Long> {

	@Query(nativeQuery = true, value = "SELECT * FROM doctor_table dt WHERE dt.name = :name")
	Optional<Doctor> findDoctorByName(@Param("name") String name);
}
