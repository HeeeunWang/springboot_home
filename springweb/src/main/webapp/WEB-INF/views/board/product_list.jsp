<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp">
    <jsp:param name="title" value="SpringBoot Shop - Product List"/>
    <jsp:param name="headerTitle" value="제품 목록 페이지"/>
</jsp:include>
<h2 class="my-3">제품 목록</h2>
<form action="${pageContext.request.contextPath}/product/list" method="get" class="my-2">
    <input type="text" name="searchProduct" placeholder="검색하실 제품명을 입력하세요." value="${searchProduct}">
    <button type="submit">검색</button>
</form>
<table class="table table-coloring table-striped table-hover">
    <thead>
        <tr>
            <th>등록 번호</th>
            <th>제품명</th>
            <th>카테고리</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="product" items="${productList}">
            <tr>
                <th>${product.id}</th>
                <th><a href="${pageContext.request.contextPath}/product/detail/${product.id}">${product.productName}</a></th>
                <th>${product.category}</th>
            </tr>
        </c:forEach>        
    </tbody>
</table>
<p></p>
<a href="${pageContext.request.contextPath}/product/create">제품 등록하러 가기</a>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"></jsp:include>