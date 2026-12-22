package com.mysite.springweb.product;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.PositiveOrZero;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class ProductForm {
    @NotEmpty(message = "제품명은 필수 항목입니다.")
    @Size(max=300, message = "제품명은 300자 이하여야 합니다.")
    private String productName;

    @NotEmpty(message = "카테고리는 필수 항목입니다.")
    private String category;

    @NotNull(message = "가격은 필수 항목입니다.")
    @Positive(message = "가격는 1 이상이어야 합니다.")
    private Integer price;

    @NotNull(message = "재고는 필수 항목입니다.")
    @PositiveOrZero(message = "재고는 0 이상이어야 합니다.")
    @Max(value=10000, message="재고는 10,000개 이하여야 합니다.")
    private Integer stock;
}
