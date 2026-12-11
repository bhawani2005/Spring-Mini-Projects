package com.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.entity.Product;
import com.service.ProductService;

@RestController
@RequestMapping("/data")
public class ProductController {
	
	@Autowired
	private ProductService service;
	
	@GetMapping("/")
	public List<Product> getAllData(){
		return service.getAllProduct();
	}
	
	@GetMapping("/{id}")
	public Product searchProduct(@PathVariable("id") int id) {
		return service.getAProduct(id);
	}
	
	@PostMapping("/insert")
	public String insertProduct(@RequestBody Product product) {
		return service.insertProduct(product);
	}
	
	@PostMapping("/update/{id}")
	public String updateProduct(@PathVariable("id") int id,
			@RequestBody Product product) {
		return service.updateProduct(id, product);
	}
	
	@PatchMapping("/update/{id}")
	public String updateProductInChunks(@PathVariable("id") int id, @RequestBody Product product) {
		return service.updateProductInChunks(id, product);
	}
	
	@GetMapping("/delete/{id}")
	public String deleteProduct(@PathVariable("id") int id) {
		return service.deleteProduct(id);
	}
 }
