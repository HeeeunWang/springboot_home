<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri ="http://www.springframework.org/tags" %>
<spring:hasBindErrors name = "${param.formName}">
    <c:if test="${errors.hasGlobalErrors() or errors.hasFieldErrors()}">
        <div class="alert alert-danger" role="alert">
            <c:forEach var="err" items="${errors.allErrors}">
                <div>${err.defaultMessage}</div>
            </c:forEach>
        </div>
    </c:if>
</spring:hasBindErrors>