<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
        <link rel="stylesheet" href="/style.css">
        <title>질문 목록</title>
        <style>
            tr, th, td {
                padding: 0 15px;
            }
        </style>
    </head>
    <body>
        <h2>Question List</h2>
        <table class="table table-striped table-hover table-test">
            <thead class="table-dark">
                <tr>
                    <th>제목</th>
                    <!-- <th>내용</th> -->
                    <th>생성일자</th>
                </tr>                
            </thead>
            <tbody>
                <c:forEach var="question" items="${questionList}">
                    <tr>
                        <td><a href="/question/detail/${question.id}">${question.subject}</a></td>
                        <!-- <td>${question.content}</td> -->
                        <td>${question.createDate}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
        <button><a href="${pageContext.request.contextPath}/question/create">질문 등록하기</a></button>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>
    </body>
</html>