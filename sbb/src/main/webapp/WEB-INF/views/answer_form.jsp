<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ include file="/WEB-INF/views/layout/common_taglibs.jsp" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp">
    <jsp:param name="title" value="답변 수정"/>
</jsp:include>

<div class="container">
    <h5 class="my-3 border-bottom pd-2">답변 수정 페이지</h5>
    <form:form modelAttribute="answerForm" method="post">
        <jsp:include page="/WEB-INF/views/layout/form_errors.jsp">
            <jsp:param name="formName" value="answerForm"/>
        </jsp:include>
        <div class="mb-3">
            <label for="content" class="form-label">내용</label>
            <form:textarea path="content" cssClass="form-control" rows="10"/>
        </div>
        <button type="submit" class="btn btn-gray">저장하기</button>
    </form:form>
</div>

<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>