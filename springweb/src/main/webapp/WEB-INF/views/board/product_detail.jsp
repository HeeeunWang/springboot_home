<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp">
    <jsp:param name="title" value="SpringBoot Shop - Product Detail"/>
    <jsp:param name="headerTitle" value="제품 상세 페이지"/>
</jsp:include>
<table>
    <tr><th>제품번호</th><td>${product.id}</td></tr>
    <tr><th>제품명</th><td>${product.productName}</td></tr>
    <tr><th>카테고리</th><td>${product.category}</td></tr>
    <tr><th>가격</th><td>${product.price}</td></tr>
    <tr><th>재고</th><td>${product.stock}</td></tr>
    <tr><th>제품등록일</th><td>${product.createDate}</td></tr>
    <tr><th>최신수정일</th><td>${product.modifyDate}</td></tr>
</table>
<p></p>
<form action="${pageContext.request.contextPath}/product/update/${product.id}" method="get">
    <input type="submit" value="수정">
</form>
<p></p>
<h5><c:out value="${fn:length(product.reviewList)}"/> 개의 리뷰가 있습니다.</h5>
<div>
    <ul class="review-list">
        <c:forEach var="review" items="${product.reviewList}">
            <li>${review.content}</li>
            <form action="${pageContext.request.contextPath}/review/delete/${review.id}" method="post">
                <input type="submit" value="삭제">
            </form>
        </c:forEach>
    </ul>
</div>
<p></p>
<form action="${pageContext.request.contextPath}/review/create/${product.id}" method="post">
    <textarea name="content" id="content" rows="3"></textarea>
    <input type="submit" value="답변 등록">
</form>
<p></p>
<a href="${pageContext.request.contextPath}/product/list">제품 목록으로 돌아가기</a>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"></jsp:include>