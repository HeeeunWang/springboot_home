<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ include file="/WEB-INF/views/common/taglibs.jsp" %>
<!DOCTYPE html>
<html lang="ko">
    <head>
        <meta charset="UTF-8">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
        <link rel="stylesheet" href="/style.css">
        <title><c:out value="${param.title}"/> - springboot</title>
        <style>
            
        </style>
    </head>
    <body>
        <%@ include file="/WEB-INF/views/layout/navbar.jsp" %>
        <div class="mx-3 my-3">
            <header class="my-3 pd-2"><c:out value="${param.headerTitle}"/></header>
            <hr>
    