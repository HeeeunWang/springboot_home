<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="spring" uri ="http://www.springframework.org/tags" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp"></jsp:include>
<div class="mx-3 my-3">
    <h5 class="my-3 border-bottom pd-2">질문 등록</h5>
    <form:form action="${pageContent.request.contextPath}/question/create" method="post" modelAttribute="questionForm">
        <jsp:include page="/WEB-INF/views/form_errors.jsp">
            <jsp:param name="formName" value="questionForm"/>
        </jsp:include>
        <div class="mb-3">
            <label for="subject" class="form-label">제목</label>
            <form:input type="text" path="subject" cssClass="form-control" placeholder="제목을 입력하세요." />
            <spring:hasBindErrors name="questionForm">
                <c:if test="${errors.hasFieldErrors('subject')}">
                    <div class="text-danger small">
                        <c:forEach var="err" items="${errors.getFieldErrors('subject')}">
                            <div>${err.defaultMessage}</div>
                        </c:forEach>
                    </div>
                </c:if>
            </spring:hasBindErrors>
        </div>
        <div>
            <label for="content" class="form-label">내용</label>
            <form:textarea path="content" class="form-control" placeholder="내용을 입력하세요." value="${questionForm.content}" rows="10"/>
            <spring:hasBindErrors name="questionForm">
                <c:if test="${errors.hasFieldErrors('content')}">
                    <div class="text-danger small">
                        <c:forEach var="err" items="${errors.getFieldErrors('content')}">
                            <div>${err.defaultMessage}</div>
                        </c:forEach>
                    </div>
                </c:if>
            </spring:hasBindErrors>
        </div>
        <button type="submit" class="btn btn-gray my-2">저장하기</button>
    </form:form>
</div>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"></jsp:include>