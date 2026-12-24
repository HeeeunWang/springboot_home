<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ include file="/WEB-INF/views/common/taglibs.jsp" %>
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
        <tr class="text-center">
            <th>번호</th>
            <th class="w-50">제품명</th>
            <th>카테고리</th>
            <th>등록일자</th>
        </tr>
    </thead>
    <tbody>
        <c:forEach var="product" items="${paging.content}" varStatus="loop">
            <tr class="text-center">
                <td>${paging.totalElements - (paging.number * paging.size) - loop.index}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/product/detail/${product.id}">${product.productName}</a>
                    <c:if test="${fn:length(product.reviewList)>0}">
                        <span class="text-danger small ms-2">${fn:length(product.reviewList)}</span>
                    </c:if>
                </td>
                <td>${product.category}</td>
                <td>${product.createDate}</td>
            </tr>
        </c:forEach>
    </tbody>
</table>
<jsp:include page="/WEB-INF/views/layout/pagination.jsp">
    <jsp:param name="setPageRange" value="5"/>
</jsp:include>
<p></p>
<a href="${pageContext.request.contextPath}/product/create">제품 등록하러 가기</a>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"></jsp:include>