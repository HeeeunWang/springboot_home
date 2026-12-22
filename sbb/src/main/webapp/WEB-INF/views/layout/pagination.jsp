<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:if test="${!paging.isEmpty()}">
    <ul class="pagination justify-content-center">
        <li class="page-item ${!paging.hasPrevious() ? 'disabled' : ''}">
            <a class="page-link" href="?page=${paging.number-1}"><span>이전</span></a>
        </li>
        <c:forEach var="page" begin="0" end="${paging.totalPages-1}">
            <c:choose>
                <c:when test="${paging.number < 5}">
                    <c:if test="${page < 11}">
                        <li class="page-item ${page==paging.number ? 'active' : ''}">
                            <a class="page-link" href="?page=${page}">${page}</a>
                        </li>
                    </c:if>
                </c:when>
                <c:when test="${paging.number >= paging.totalPages-5}">
                    <c:if test="${paging.totalPages-10-1 <= page}">
                        <li class="page-item ${page==paging.number ? 'active' : ''}">
                            <a class="page-link" href="?page=${page}">${page}</a>
                        </li>
                    </c:if>
                </c:when>
                <c:otherwise>
                    <c:if test="${(page >= paging.number-5) and (page <= paging.number+5)}">
                        <li class="page-item ${page==paging.number ? 'active' : ''}">
                            <a class="page-link" href="?page=${page}">${page}</a>
                        </li>
                    </c:if>
                </c:otherwise>
            </c:choose>
            <%-- <c:if test="${(page >= paging.number-5) and (page <= paging.number+5)}">
                <li class="page-item ${page==paging.number ? 'active' : ''}">
                    <a class="page-link" href="?page=${page}">${page}</a>
                </li>
            </c:if> --%>
        </c:forEach>
        <li class="page-item ${!paging.hasNext() ? 'disabled' : ''}">
            <a class="page-link" href="?page=${paging.number+1}"><span>다음</span></a>
        </li>
    </ul>
</c:if>