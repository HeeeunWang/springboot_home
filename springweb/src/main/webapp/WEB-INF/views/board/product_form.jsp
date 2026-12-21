<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp">
    <jsp:param name="title" value="SpringBoot Shop - Product Register"/>
    <jsp:param name="headerTitle" value="제품 등록 페이지"/>
</jsp:include>
<form class="product-save" action="${pageContext.request.contextPath}/product/create" method="post">
    <div>
        <label>제품명</label>
        <input type="text" name="productName" placeholder="제품명을 입력하세요." required>
    </div>
    <div>
        <label>카테고리</label>
        <select name="category" required>
            <option value="">카테고리를 선택하세요.</option>
            <option value="전자제품">전자제품</option>
            <option value="문구/굿즈">문구/굿즈</option>
            <option value="의류/잡화">의류/잡화</option>
            <option value="도서/문서">도서/문서</option>
            <option value="기타">기타</option>
        </select>
    </div>
    <div>
        <label>가격</label>
        <input type="number" name="price" placeholder="가격을 입력하세요." step="100" required>
    </div>
    <div>
        <label>재고</label>
        <input type="number" name="stock" placeholder="재고를 입력하세요." required>
    </div>
    <button type="submit">등록</button>
</form>
<p></p>
<a href="${pageContext.request.contextPath}/product/list">제품 목록으로 돌아가기</a>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"></jsp:include>