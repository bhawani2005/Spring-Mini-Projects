package com.repository;

import java.util.List;

import org.springframework.stereotype.Repository;

import com.entity.Product;

@Repository
public interface ProductRepository {
	
	public List<Product> getAllProduct();
	
	public Product getAProduct(int id);
	
	public String insertProduct(Product product);
	
	public String updateProduct(int id, Product product);
	
	public String updateProductInChunks(int id, Product product);
	
	public String deleteProduct(int id);
}
