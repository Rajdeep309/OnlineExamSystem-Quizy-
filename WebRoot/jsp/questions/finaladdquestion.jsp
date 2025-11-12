
<%@page import="com.online.jdbc.dao.QuestionDao"%>
<%@page import="com.online.jdbc.dto.QuestionsDto"%>
<%
  Integer qid = (Integer)session.getAttribute("qid");
  if(qid==null) 
    qid = 0;
  qid++;
  session.setAttribute("qid", qid);
   
%> 
<jsp:useBean id="question" class="com.online.jdbc.dto.QuestionsDto" scope="request"/>
<jsp:setProperty property="*" name="question"/>

<%
 
  question.setQid(qid);
  question.setExamid((String)session.getAttribute("examid"));
  System.out.print(question);
  boolean status = new QuestionDao().insertQuestion(question);
  if(!status) {%>
    <h1>Failed to insert new Question</h1>
   <%} 
  %>
   
  <% 
  pageContext.forward("addquestion.jsp");
 
 %>



