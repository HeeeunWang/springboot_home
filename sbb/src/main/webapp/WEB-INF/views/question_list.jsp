<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp"></jsp:include>
<div class="my-3 mx-3">
    <h2>Question List</h2>
    <table class="table table-striped table-hover table-test">
        <thead class="table-dark">
            <tr>
                <th>번호</th>
                <th>제목</th>
                <th>생성일자</th>
            </tr>                
        </thead>
        <tbody>
            <c:forEach var="question" items="${paging.content}" varStatus="loop">
                <tr>
                    <!-- <td>${question.id}</td> -->
                    <td>${paging.totalElements - (paging.number * paging.size) - loop.index}</td>
                    <td>
                        <a href="/question/detail/${question.id}">${question.subject}</a>
                        <c:if test="${fn:length(question.answerList)>0}">
                            <span class="text-danger small ms-2">${fn:length(question.answerList)}</span>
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
</div>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"></jsp:include>