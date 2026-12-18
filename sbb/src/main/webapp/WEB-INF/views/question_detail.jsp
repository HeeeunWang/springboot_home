<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>질문 상세</title>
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
        <form action="${pageContext.request.contextPath}/answer/create/${question.id}" method="post">
            <textarea name="content" id="content" rows="5"></textarea>
            <input type="submit" value="답변 등록">
        </form>
    </body>
</html>