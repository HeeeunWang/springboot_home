package com.mysite.sbb.question;

import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;


public interface QuestionRepository extends JpaRepository<Question, Integer>{
    // subject로 검색
    // Question findBySubject(String subject); // 이 경우 없으면 null
    Optional<Question> findBySubject(String subject); // 이 경우도 단일 반환만 받지만 없는 경우 빈 Optional이 반환됨
    // content로 검색
    Question findBySubjectAndContent(String subject, String content);
    // 문자열 포함 subject 검색
    List<Question> findBySubjectLike(String subject);
    // Pageable 객체를 받아 반환
    Page<Question> findAll(Pageable pageable);
}
