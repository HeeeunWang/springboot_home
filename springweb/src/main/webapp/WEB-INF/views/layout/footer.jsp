<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ include file="/WEB-INF/views/common/taglibs.jsp" %>
        </div>  
        <hr>
        <footer class="mx-3 my-3">© 2026 SPRINGBOOT</footer>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js" integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM" crossorigin="anonymous"></script>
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
        <c:if test="${not empty alertMessage}">
            <script>
                alert("${alertMessage}");
            </script>
        </c:if>
    </body>
</html>