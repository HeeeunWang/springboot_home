package com.mysite.springweb.review;

import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class ReviewForm {
    @NotEmpty(message = "리뷰 내용은 필수 항목입니다.")
    @Size(max=500, message = "리뷰는 500자 이하여야 합니다.")
    private String content;
}
