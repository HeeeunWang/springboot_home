<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>질문 목록</title>
        <style>
            tr, th, td {
                padding: 0 15px;
            }
        </style>
    </head>
    <body>
        <h2>Question List</h2>
        <table>
            <thead>
                <tr>
                    <th>제목</th>
                    <th>내용</th>
                    <th>생성일자</th>
                </tr>                
            </thead>
            <tbody>
                <c:forEach var="question" items="${questionList}">
                    <tr>
                        <td>${question.subject}</td>
                        <td>${question.content}</td>
                        <td>${question.createDate}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </body>
</html>