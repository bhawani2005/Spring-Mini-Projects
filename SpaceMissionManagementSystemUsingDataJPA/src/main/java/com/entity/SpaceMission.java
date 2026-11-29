package com.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.Data;

@Entity
@Table(name = "spaceMission")
@Data
public class SpaceMission {

	@Id
	@GeneratedValue(strategy = GenerationType.SEQUENCE)
	private long id;
	
	private String missionName;
	private String agencyName;
	private String destination;
	private double budget;
	private int launchYear;
	private String missionStatus;
}
