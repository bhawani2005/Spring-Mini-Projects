package com.Model;

public class FlightModel {

	private String name;
	private String flightNumber;
	private String source;
	private String destination;
	
	public FlightModel() {
		super();
	}

	public FlightModel(String name, String flightNumber, String source, String destination) {
		super();
		this.name = name;
		this.flightNumber = flightNumber;
		this.source = source;
		this.destination = destination;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getFlightNumber() {
		return flightNumber;
	}

	public void setFlightNumber(String flightNumber) {
		this.flightNumber = flightNumber;
	}

	public String getSource() {
		return source;
	}

	public void setSource(String source) {
		this.source = source;
	}

	public String getDestination() {
		return destination;
	}

	public void setDestination(String destination) {
		this.destination = destination;
	}
	
	
}
