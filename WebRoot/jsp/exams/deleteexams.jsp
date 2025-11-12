<%@page import="com.online.jdbc.dao.ExamsDao"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.online.jdbc.dto.*"%>
<%@page errorPage="error.jsp" %>
<%@ taglib prefix='c' uri="http://java.sun.com/jsp/jstl/core" %>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Select Exam</title>
  <style>
    /* Resetting default styles */
    * {
      margin: 0; 
      padding: 0;
      box-sizing: border-box;
    }

    /* Body Styling */
    body {
      font-family: 'Arial', sans-serif;
      background: linear-gradient(135deg, #6a11cb, #2575fc); /* Soft Blue Gradient */
      color: #fff;
      padding: 50px;
      text-align: center;
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      flex-direction: column;
    }

    /* Header Styling */
    h1 {
      font-size: 36px;
      margin-bottom: 30px;
      font-family: 'Verdana', sans-serif;
      color: #fff;
      text-shadow: 2px 2px 10px rgba(0, 0, 0, 0.5);
    }

    /* Form Styling */
    form {
      display: flex;
      flex-direction: column;
      align-items: center;
      width: 100%;
      max-width: 500px;
      margin-top: 20px;
    }

    select {
      padding: 10px;
      font-size: 16px;
      width: 250px;
      margin-bottom: 20px;
      border-radius: 8px;
      border: 2px solid #9c27b0; /* Matching border color */
      background-color: #fff;
      color: #333;
    }

    /* Button Styling */
    input[type="submit"] {
      padding: 12px 30px;
      background-color: #9c27b0; /* Purple color */
      color: white;
      border: 2px solid #9c27b0;
      font-size: 16px;
      border-radius: 10px;
      cursor: pointer;
      transition: background-color 0.3s ease;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.2);
    }

    /* Button Hover Effect */
    input[type="submit"]:hover {
      background-color: #7b1fa2; /* Darker Purple on Hover */
      transform: scale(1.1); /* Slight zoom effect */
    }

    input[type="submit"]:active {
      transform: scale(1); /* Return to normal size on click */
    }

    /* Responsive Styles */
    @media (max-width: 768px) {
      h1 {
        font-size: 28px;
      }

      select {
        width: 200px;
        font-size: 14px;
      }

      input[type="submit"] {
        font-size: 14px;
        padding: 10px 25px;
      }
    }

  </style>
</head>
<body>
  <%
    ArrayList<ExamsDto> list = new ExamsDao().selectAllExams();
    pageContext.setAttribute("list", list, 1);
    System.out.println("hello i at delete exams");
  %>
  <h1>Select Exam to Remove</h1>
  <form action="finaldeleteexams.jsp" method="post">
    <select name="examid">
      <c:forEach items="${list}" var="e">
        <option value="${e.examid}" name="examid">${e.topic}</option>
      </c:forEach>
    </select>
    <input type="submit" value="Remove Test" />
  </form>
</body>
</html>
