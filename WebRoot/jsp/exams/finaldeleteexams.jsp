<%@page import="com.online.jdbc.dao.ExamsDao"%>
<%@ taglib prefix='c' uri="http://java.sun.com/jsp/jstl/core" %>
<%@page errorPage="error.jsp" %>
<c:set var="message" value="deleted" scope="request"/>
<%
  ExamsDao eDao = new ExamsDao();
  String examid = request.getParameter("examid");
  System.out.println("final examid "+examid);
  if (examid != null && eDao.deleteExams(examid)) { 
%>
    <h2>Exam successfully removed!</h2>
    <jsp:forward page="deleteexams.jsp"/>
<%
  } else {
%>
    <h2>Failed to remove exam. Please try again.</h2>
    <jsp:forward page="failure.jsp"/>
<%
  }
%>
