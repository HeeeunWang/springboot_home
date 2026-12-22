<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp"></jsp:include>
<div class="mx-3 my-3">
    <h5 class="my-3 border-bottom pd-2">질문 상세 페이지</h5>
    <div>
        <h5 class="border-bottom py-2">${question.subject}</h5>
        <div class="card my-3">
            <div class="card-body">
                <div class="card-text" style="white-space: pre-line;">
                    <c:out value="${question.content}"/>
                </div> 
                <div class="d-flex justify-content-end">
                    <div class="badge text-dark p-2 text-start">
                        <p>${question.createDate}</p>
                    </div>
                </div>
            </div>
        </div>                        
    </div>
    <h6 class="border-bottom my-3 py-2">
        <c:out value="${fn:length(question.answerList)}"/>개의 답변이 있습니다.
    </h6>
    <div>
        <c:forEach var="answer" items="${question.answerList}">
            <div class="card my-3">
                <div class="card-body">
                    <div class="card-text" style="white-space: pre-line;">
                        <c:out value="${answer.content}"/>
                    </div>
                    <div class="d-flex justify-content-end">
                        <div class="badge text-dark p-2 text-start">
                            <p>${answer.createDate}</p>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
    <hr>
    <jsp:include page="/WEB-INF/views/form_errors.jsp">
        <jsp:param name="formName" value="answerForm"/>
    </jsp:include>
    <form action="${pageContext.request.contextPath}/answer/create/${question.id}" method="post">
        <textarea name="content" id="content" rows="5" class="form-control"></textarea>
        <input type="submit" value="답변 등록" class="btn btn-gray my-2">
    </form>
</div>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"></jsp:include>