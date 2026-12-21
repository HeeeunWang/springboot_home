<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<c:set var="isCreate" value="${empty product}"/>
<jsp:include page="/WEB-INF/views/layout/header.jsp">
    <jsp:param name="title" value="SpringBoot Shop - Product Register"/>
    <jsp:param name="headerTitle" value="${isCreate ? '제품 등록 페이지':'제품 수정 페이지'}"/>
</jsp:include>
<c:choose>
    <c:when test="${isCreate}">
        <c:url var="formAction" value="${pageContext.request.contextPath}/product/create" />
    </c:when>
    <c:otherwise>
        <c:url var="formAction" value="${pageContext.request.contextPath}/product/update/${product.id}" />
    </c:otherwise>
</c:choose>
<form class="product-save" action="${formAction}" method="post">
    <div>
        <label>제품명</label>
        <input type="text" name="productName" placeholder="제품명을 입력하세요." value="${product.productName}" required>
    </div>
    <div>
        <label>카테고리</label>
        <select name="category" required>
            <option value="">카테고리를 선택하세요.</option>
            <option value="전자제품" ${product.category == "전자제품" ? 'selected' : ''}>전자제품</option>
            <option value="문구/굿즈" ${product.category == "문구/굿즈" ? 'selected' : ''}>문구/굿즈</option>
            <option value="의류/잡화" ${product.category == "의류/잡화" ? 'selected' : ''}>의류/잡화</option>
            <option value="도서/문서" ${product.category == "도서/문서" ? 'selected' : ''}>도서/문서</option>
            <option value="기타" ${product.category == "기타" ? 'selected' : ''}>기타</option>
        </select>
    </div>
    <div>
        <label>가격</label>
        <input type="number" name="price" placeholder="가격을 입력하세요." value="${product.price}" step="100" required>
    </div>
    <div>
        <label>재고</label>
        <input type="number" name="stock" placeholder="재고를 입력하세요." value="${product.stock}" required>
    </div>
    <button type="submit">등록</button>
</form>
<p></p>
<a href="${pageContext.request.contextPath}/product/list">제품 목록으로 돌아가기</a>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"></jsp:include>