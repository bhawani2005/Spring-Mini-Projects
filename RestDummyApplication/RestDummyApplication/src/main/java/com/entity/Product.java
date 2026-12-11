package com.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class Product {

	private int id;
	private String productName;
	private String productDescription;
	private float productPrice;
	private boolean inStock;
	
	public Product(String productDescription, float productPrice) {
		super();
		this.productDescription = productDescription;
		this.productPrice = productPrice;
	}
	
	public Product(boolean inStock) {
		super();
		this.inStock = inStock;
	}
	
	
}
