package com.service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;

import com.entity.Product;
import com.repository.ProductRepository;

@Service
public class ProductService implements ProductRepository {
	
	List<Product> products = new ArrayList<Product>();
	
	public ProductService() {
		
		products.add(new Product(101, "Phone", "128 GB RAM, 80MP, OledScreen", 80000, true));
		products.add(new Product(102, "Laptop", "It is the Best In Market", 60000, true));
	}

	@Override
	public List<Product> getAllProduct() {
		return products;
	}

	@Override
	public Product getAProduct(int id) {
		return products.stream().filter(p -> p.getId()==id).findFirst().orElse(null);
	}

	@Override
	public String insertProduct(Product product) {
		if (product!=null) {
			products.add(product);
			return "product added";
		}
		else {
			return "No Product Found";
		}
	}

	@Override
	public String updateProduct(int id, Product product) {
		Product aProduct = getAProduct(id);
		
		if (aProduct != null) {
			aProduct.setId(product.getId());
			aProduct.setProductName(product.getProductName());
			aProduct.setProductDescription(product.getProductDescription());
			aProduct.setProductPrice(product.getProductPrice());
			aProduct.setInStock(product.isInStock());
			return "Product Updated";
		}
		else {
			return "Product Not found";
		}
	}

	@Override
	public String updateProductInChunks(int id, Product product) {
		boolean result = false;
		Product aProduct = getAProduct(id);
		if (product.getProductDescription() != null) {
			aProduct.setProductDescription(product.getProductDescription());
			result = true;
		}
		if(product.getProductPrice() != 0.0) {
			aProduct.setProductPrice(product.getProductPrice());
			result = true;
		}
		
		if (product.isInStock() != false) {
			aProduct.setInStock(product.isInStock());
			result = true;
		}
		if(result) {
			products.add(aProduct);
			return "Product Updated.";
		}
		else {
			return "Product Not found";
		}
	}

	@Override
	public String deleteProduct(int id) {
		products.removeIf(e -> e.getId() == id);
		return "product Remove.";
	}

}
