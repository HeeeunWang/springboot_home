<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="spring" uri ="http://www.springframework.org/tags" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>질문 등록</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
        <link rel="stylesheet" href="/style.css">
    </head>
    <body>
        <div>
            <h5>질문 등록</h5>
            <form action="${pageContent.request.contextPath}/question/create" method="post">
                <!-- 검증 오류 출력 -->
                <!-- <spring:hasBindErrors name = "questionForm">
                    <c:if test="${errors.hasGlobalErrors() or errors.hasFieldErrors()}">
                        <div class="alert alert-danger" role="alert">
                            <c:forEach var="err" items="${errors.allErrors}">
                                <div>${err.defaultMessage}</div>
                            </c:forEach>
                        </div>
                    </c:if>
                </spring:hasBindErrors> -->
                <jsp:include page="/WEB-INF/views/form_errors.jsp">
                    <jsp:param name="formName" value="questionForm"/>
                </jsp:include>
                <div>
                    <label for="subject" class="form-label">제목</label>
                    <input type="text" name="subject" class="form-control" placeholder="제목을 입력하세요." value="${questionForm.subject}">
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
                    <textarea name="content" class="form-control" placeholder="내용을 입력하세요." value="${questionForm.content}" rows="10"></textarea>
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
                <input type="submit" value="저장하기">
            </form>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>
    </body>
</html>