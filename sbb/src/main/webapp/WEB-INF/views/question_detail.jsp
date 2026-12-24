<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ include file="/WEB-INF/views/layout/common_taglibs.jsp" %>
<jsp:include page="/WEB-INF/views/layout/header.jsp">
    <jsp:param name="title" value="질문 상세"/>
</jsp:include>

<h5 class="my-3 border-bottom pd-2">질문 상세 페이지</h5>
<div>
    <h5 class="border-bottom py-2">${question.subject}</h5>
    <div class="card my-3">
        <div class="card-body">
            <div class="my-3 card-text" style="white-space: pre-line;">
                <c:out value="${question.content}"/>
            </div>
            <div class="d-flex justify-content-between align-items-end">
                <div>
                    <c:if test="${pageContext.request.userPrincipal!=null and question.author!=null and pageContext.request.userPrincipal.name==question.author.username}">
                        <a href="${ctx}/question/modify/${question.id}" class="btn btn-gray">수정</a>
                    </c:if>
                    <c:if test="${pageContext.request.userPrincipal!=null and question.author!=null and pageContext.request.userPrincipal.name==question.author.username}">
                        <a href="javascript:void(0);" data-uri="${ctx}/question/delete/${question.id}" class="delete btn btn-gray">삭제</a>
                    </c:if>
                </div>
                <div>
                    <div class="badge text-dark p-2 text-start">
                        <div>
                            <c:if test="${question.author!=null}">
                                <c:out value="${question.author.username}"/>
                            </c:if>
                        </div>
                        <div>created at ${question.createDate}</div>
                        <c:if test="${question.modifyDate!=null}">
                            <div>modified at ${question.modifyDate}</div>
                        </c:if>
                    </div>
                </div>
            </div>       
            
        </div>
    </div>                     
</div>
<h6 class="border-bottom my-3 py-2">
    <c:out value="${fn:length(question.answerList)}"/>개의 답변이 있습니다.
</h6>
<div>
    <c:forEach var="answer" items="${question.answerList}">
        <div class="card my-3">
            <div class="card-body">
                <div class="my-3 card-text" style="white-space: pre-line;">
                    <c:out value="${answer.content}"/>
                </div>
                <div class="d-flex justify-content-between align-items-end">
                    <div>
                        <c:if test="${pageContext.request.userPrincipal!=null and answer.author!=null and pageContext.request.userPrincipal.name==answer.author.username}">
                            <a href="/answer/modify/${answer.id}" class="btn btn-gray">수정</a>
                        </c:if>
                        <c:if test="${pageContext.request.userPrincipal!=null and answer.author!=null and pageContext.request.userPrincipal.name==answer.author.username}">
                            <a href="javascript:void(0)" data-uri="${ctx}/answer/delete/${answer.id}" class="delete btn btn-gray">삭제</a>
                        </c:if>
                    </div>
                    <div class="badge text-dark p-2 text-start">
                        <div class="mb-2">
                            <c:if test="${answer.author!=null}">
                                <c:out value="${answer.author.username}"/>
                            </c:if>
                        </div>
                        <div>created at ${answer.createDate}</div>
                        <c:if test="${answer.modifyDate!=null}">
                            <div>modified at ${answer.modifyDate}</div>
                        </c:if>                        
                    </div>
                </div>
                
            </div>
        </div>
    </c:forEach>
</div>
<hr>
<jsp:include page="/WEB-INF/views/layout/form_errors.jsp">
    <jsp:param name="formName" value="answerForm"/>
</jsp:include>
<form:form action="${pageContext.request.contextPath}/answer/create/${question.id}" method="post" modelAttribute="answerForm">
    <sec:authorize access="isAnonymous()">
        <form:textarea path="content" id="content" rows="5" cssClass="form-control" disabled="true"/>
    </sec:authorize>
    <sec:authorize access="isAuthenticated()">
        <form:textarea path="content" id="content" rows="5" cssClass="form-control"/>
    </sec:authorize>
    <input type="submit" value="답변 등록" class="btn btn-gray my-2">
</form:form>
<script type="text/javascript">
    const delete_elements= document.getElementsByClassName("delete");
    Array.from(delete_elements).forEach(
        function(element) {
            element.addEventListener(
                "click", 
                function() {
                    if(confirm("정말로 삭제하시겠습니까?")){
                        location.href = this.dataset.uri;
                    }
                }
            );
        }
    );
</script>
<jsp:include page="/WEB-INF/views/layout/footer.jsp"></jsp:include>