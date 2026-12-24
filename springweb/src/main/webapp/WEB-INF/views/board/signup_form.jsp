<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ include file="/WEB-INF/views/common/taglibs.jsp" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp">
    <jsp:param name="title" value="SpringBoot Shop - User Signup"/>
    <jsp:param name="headerTitle" value="회원 가입 페이지"/>
</jsp:include>

<h2 class="my-3">회원 가입</h2>

<form:form action="${ctx}/user/signup" method="post" modelAttribute="siteUserCreateForm">
    <jsp:include page="/WEB-INF/views/layout/form_errors.jsp">
        <jsp:param name="formName" value="siteUserCreateForm"/>
    </jsp:include>
    <div class="mb-3">
        <label for="username" class="form-label">사용자 ID</label>
        <form:input path="username" cssClass="form-control"/>
    </div>
    <jsp:include page="/WEB-INF/views/layout/form_errors_alert.jsp">
        <jsp:param name="formName" value="siteUserCreateForm"/>
        <jsp:param name="formField" value="username"/>
    </jsp:include>
    <div class="mb-3">
        <label for="password1" class="form-label">비밀번호</label>
        <form:input path="password1" cssClass="form-control"/>
    </div>
    <div class="mb-3">
        <label for="password2" class="form-label">비밀번호 확인</label>
        <form:input path="password2" cssClass="form-control"/>
    </div>
    <jsp:include page="/WEB-INF/views/layout/form_errors_alert.jsp">
        <jsp:param name="formName" value="siteUserCreateForm"/>
        <jsp:param name="formField" value="password2"/>
    </jsp:include>
    <div class="mb-3">
        <label for="email" class="form-label">이메일</label>
        <form:input path="email" cssClass="form-control"/>
    </div>
    <jsp:include page="/WEB-INF/views/layout/form_errors_alert.jsp">
        <jsp:param name="formName" value="siteUserCreateForm"/>
        <jsp:param name="formField" value="email"/>
    </jsp:include>
    <button type="submit" class="btn btn-gray">회원가입</button>
</form:form>

<jsp:include page="/WEB-INF/views/layout/footer.jsp"></jsp:include>