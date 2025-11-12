<%@ page import="com.online.jdbc.dao.StudentDao"%>
<%@ page import="com.online.jdbc.dto.StudentDto"%>
<%@ page import="com.online.jdbc.exception.DBException"%>
<%@ page errorPage="error.jsp"%>
<jsp:useBean id="student" class="com.online.jdbc.dto.StudentDto" scope="request" />
<jsp:setProperty property="*" name="student" />
  
<%@ taglib prefix='c' uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="message" value="inserted" scope="request" />
 
<%
    int id = 0;
    StudentDao sDao = new StudentDao();
    id = sDao.insertStudent((StudentDto) request.getAttribute("student"));
    if (id != -1) {
%>       
    <c:set var="id" value="<%=id %>" scope="request"></c:set>
    <jsp:forward page="register.jsp" />
<%
    } else {
%>
    <jsp:forward page="failure.jsp" />
<%
    } // else
%>
