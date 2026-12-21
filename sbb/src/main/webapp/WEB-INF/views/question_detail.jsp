<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>질문 상세</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
        <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/style.css">
    </head>
    <body>
        <h2>질문 상세 페이지</h2>
        <div>
            <h2>${question.subject}</h2>
            <p>${question.content}</p>
        </div>
        <h5><c:out value="${fn:length(question.answerList)}"/>개의 답변이 있습니다.</h5>
        <div>
            <ul>
                <c:forEach var="answer" items="${question.answerList}">
                    <li><c:out value="${answer.content}"/></li>
                </c:forEach>
            </ul>
        </div>
        <jsp:include page="/WEB-INF/views/form_errors.jsp">
            <jsp:param name="formName" value="answerForm"/>
        </jsp:include>
        <form action="${pageContext.request.contextPath}/answer/create/${question.id}" method="post">
            <textarea name="content" id="content" rows="5"></textarea>
            <input type="submit" value="답변 등록">
        </form>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>
    </body>
</html>