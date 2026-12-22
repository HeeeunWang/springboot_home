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
    <button type="submit" class="btn btn-gray">수정</button>
</form>
<p></p>
<h5><c:out value="${fn:length(product.reviewList)}"/> 개의 리뷰가 있습니다.</h5>
<div>
    <ul class="review-list">
        <c:forEach var="review" items="${product.reviewList}">
            <div class="d-flex justify-content-between my-2">
                <li>${review.content}</li>
                <form action="${pageContext.request.contextPath}/review/delete/${review.id}" method="post">
                    <button type="submit" class="btn btn-gray">삭제</button>
                </form>
            </div>            
        </c:forEach>
    </ul>
</div>
<p></p>
<jsp:include page="/WEB-INF/views/layout/form_errors.jsp">
    <jsp:param name="formName" value="reviewForm"/>
</jsp:include>
<form action="${pageContext.request.contextPath}/review/create/${product.id}" method="post">
    <textarea name="content" id="content" rows="3" class="my-2 w-100"></textarea>
    <div class="d-flex justify-content-between">
        <a href="${pageContext.request.contextPath}/product/list" class="btn btn-gray">제품 목록으로 돌아가기</a>
        <button type="submit" class="btn btn-gray" >리뷰 등록</button>
    </div>
    
</form>
<p></p>

<jsp:include page="/WEB-INF/views/layout/footer.jsp"></jsp:include>