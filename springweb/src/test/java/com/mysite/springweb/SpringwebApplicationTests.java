package com.mysite.springweb;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import com.mysite.springweb.product.ProductService;

@SpringBootTest
class SpringwebApplicationTests {
	@Autowired
	private ProductService productService;

	@Test
	void contextLoads() {
	}

	@Test
	void testDataForPaging(){
		for(int i=1; i<=200; i++){
			String pruductName = String.format("제품명 [%03d]",i);
			String category = "기타";
			// this.productService.create(pruductName, category, 10000, 10);
		}
	}
}
