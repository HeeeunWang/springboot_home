package com.mysite.sbb;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import com.mysite.sbb.answer.Answer;
import com.mysite.sbb.answer.AnswerRepository;
import com.mysite.sbb.answer.AnswerService;
import com.mysite.sbb.question.Question;
import com.mysite.sbb.question.QuestionRepository;
import com.mysite.sbb.question.QuestionService;

import jakarta.transaction.Transactional;

@SpringBootTest
class SbbApplicationTests {
	@Autowired
	private QuestionRepository questionRepository;
	@Autowired
	private AnswerRepository answerRepository;
	@Autowired
	private QuestionService questionService;
	@Autowired
	private AnswerService answerService;

	@Test
	void testJpa() {
		Question q1 = new Question();
		q1.setSubject("sbb가 무엇인가요?");
		q1.setContent("sbb에 대해서 알고 싶습니다.");
		q1.setCreateDate(LocalDateTime.now());
		this.questionRepository.save(q1);

		Question q2 = new Question();
		q2.setSubject("스프링 부트 모델 질문입니다.");
		q2.setContent("id는 자동으로 생성되나요?");
		q2.setCreateDate(LocalDateTime.now());
		this.questionRepository.save(q2);

		// Question q3 = new Question();
		// q3.setSubject("이걸 다시 테스트하면 q1 q2는 어떻게 되는지");
		// q3.setContent("중복으로 다시 들어가게 되나요?"); // 네 들어가네요 
		// q3.setCreateDate(LocalDateTime.now());
		// this.questionRepository.save(q3);
	}

	@Test
	void testJpaAssert(){
		List<Question> all = this.questionRepository.findAll();
		assertEquals(3, all.size());

		Question q = all.get(0);
		assertEquals("sbb가 무엇인가요?", q.getSubject());
	}

	@Test
	void testFindBy(){
		Optional<Question> oq = this.questionRepository.findById(1);
		if(oq.isPresent()){
			Question q = oq.get();
			assertEquals("sbb가 무엇인가요?", q.getSubject());
			System.out.println("testFindBy 검증 성공 - 조회된 제목: " + q.getSubject());
		}
	}

	@Test
	void testFindBySub(){
		Optional<Question> oq = this.questionRepository.findBySubject("sbb가 무엇인가요?");
		if(oq.isPresent()){ // isPresent -> 빈 Optional인지 체크
			Question q = oq.get();
			assertEquals(1, q.getId()); // 결국엔 id로 판정해야함
			System.out.println("testFindBySub 검증 성공 - 조회된 제목: " + q.getSubject());
		}		
	}

	@Test
	void testFindByBubAndCont(){
		Question q = this.questionRepository.findBySubjectAndContent("sbb가 무엇인가요?", "sbb에 대해서 알고 싶습니다.");
		assertEquals(1, q.getId());
		System.out.println("testFindByBubAndCont 검증 성공");
	}

	@Test
	void testFindBySubLike(){
		List<Question> qList = this.questionRepository.findBySubjectLike("%sbb%");
		for(Question q : qList){
			System.out.println("id " + q.getId() + " : " + q.getSubject());
		}
	}

	@Test
	void testModifySub(){
		Optional<Question> oq = this.questionRepository.findById(4);
		assertTrue(oq.isPresent());
		Question q = oq.get();
		q.setSubject("제목을 수정해요");
		this.questionRepository.save(q);
	}

	@Test
	void testModifyCont(){
		Optional<Question> oq = this.questionRepository.findById(5);
		assertTrue(oq.isPresent());
		Question q = oq.get();
		q.setContent("컨텐츠를 수정해요");
		this.questionRepository.save(q);
	}

	@Test
	void testDelete(){
		System.out.println("rows "+ this.questionRepository.count());
		Optional<Question> oq = this.questionRepository.findById(5);
		if(oq.isPresent()){
			Question q = oq.get();
			this.questionRepository.delete(q);
		}
		System.out.println("rows "+ this.questionRepository.count());
	}

	@Test
	void testAnswerJpa(){
		Optional<Question> oq = this.questionRepository.findById(2);
		assertTrue(oq.isPresent());
		Question q = oq.get();

		Answer a = new Answer();
		a.setContent(("네 자동으로 생성됩니다."));
		a.setQuestion(q);
		a.setCreateDate(LocalDateTime.now());
		this.answerRepository.save(a);
	}

	@Test
	void testMatchQNA(){
		Optional<Answer> oa = this.answerRepository.findById(1);
		assertTrue(oa.isPresent());
		Answer a = oa.get();
		assertEquals(2, a.getQuestion().getId());
	}

	@Transactional
	@Test
	void testMatchQNA2(){
		Optional<Question> oq = this.questionRepository.findById(2);
		assertTrue(oq.isPresent());
		Question q = oq.get();
		
		List<Answer> answerList = q.getAnswerList();

		assertEquals(1, answerList.size());
		
	}

	@Test
	void testDataForPaging(){
		for(int i=1; i<=300; i++){
			String subject = String.format("테스트 데이터 입니다:[%03d]",i);
			String content = "내용은 없음!";
			// this.questionService.create(subject, content);
		}
	}
}
