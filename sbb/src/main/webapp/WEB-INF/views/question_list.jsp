<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp">
    <jsp:param name="title" value="질문 목록"/>
</jsp:include>

<h2>Question List</h2>
<table class="table table-striped table-hover table-test">
    <thead class="table-dark">
        <tr class="text-center">
            <th>번호</th>
            <th class="w-50">제목</th>
            <th>글쓴이</th>
            <th>생성일자</th>
        </tr>                
    </thead>
    <tbody>
        <c:forEach var="question" items="${paging.content}" varStatus="loop">
            <tr class="text-center">
                <!-- <td>${question.id}</td> -->
                <td>${paging.totalElements - (paging.number * paging.size) - loop.index}</td>
                <td class="text-start">
                    <a href="/question/detail/${question.id}">${question.subject}</a>
                    <c:if test="${fn:length(question.answerList)>0}">
                        <span class="text-danger small ms-2">${fn:length(question.answerList)}</span>
                    </c:if>
                </td>
                <td>
                    <c:if test="${question.author!=null}">
                        <c:out value="${question.author.username}"/>
                    </c:if>
                </td>
                <td>${question.createDate}</td>
            </tr>
        </c:forEach>
    </tbody>
</table>
<jsp:include page="/WEB-INF/views/layout/pagination2.jsp">
    <jsp:param name="setPageRange" value="5"/>
</jsp:include>
<p></p>
<a href="${pageContext.request.contextPath}/question/create"><button class="btn btn-gray">질문 등록하기</button></a>

<jsp:include page="/WEB-INF/views/layout/footer.jsp"></jsp:include>