<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ include file="/WEB-INF/views/common/taglibs.jsp" %>
<!-- 페이징 처리 시작 -->
<c:set var="setPageRange" value="${empty param.setPageRange ? 5 : param.setPageRange}"/>
<c:if test="${!paging.isEmpty()}">
    <ul class="pagination justify-content-center">
        <li class="page-item ${!paging.hasPrevious() ? 'disabled' : ''}">
            <a class="page-link" href="?page=${paging.number-1}"><span>이전</span></a>
        </li>
        <c:forEach var="page" begin="0" end="${paging.totalPages-1}">
            <c:choose>
                <c:when test="${paging.number < setPageRange}">
                    <c:if test="${page < setPageRange*2+1}">
                        <li class="page-item ${page==paging.number ? 'active' : ''}">
                            <a class="page-link" href="?page=${page}">${page+1}</a>
                        </li>
                    </c:if>
                </c:when>
                <c:when test="${paging.number >= paging.totalPages-setPageRange}">
                    <c:if test="${paging.totalPages-setPageRange*2-1 <= page}">
                        <li class="page-item ${page==paging.number ? 'active' : ''}">
                            <a class="page-link" href="?page=${page}">${page+1}</a>
                        </li>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <c:if test="${(page >= paging.number-setPageRange) and (page <= paging.number+setPageRange)}">
                        <li class="page-item ${page==paging.number ? 'active' : ''}">
                            <a class="page-link" href="?page=${page}">${page+1}</a>
                        </li>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </c:forEach>
        <li class="page-item ${!paging.hasNext() ? 'disabled' : ''}">
            <a class="page-link" href="?page=${paging.number+1}"><span>다음</span></a>
        </li>
    </ul>
</c:if>