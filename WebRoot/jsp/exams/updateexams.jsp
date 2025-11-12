<%@page import="com.online.jdbc.dao.ExamsDao"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.online.jdbc.dto.ExamsDto"%>
<%@page errorPage="error.jsp"%>
<%@ taglib prefix='c' uri="http://java.sun.com/jsp/jstl/core"%>
<html lang="en">
<head> 
  <meta charset="UTF-8" /> 
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Update Exam Topic</title>
  <style> 
    /* Body Styling */
    body {
      font-family: 'Arial', sans-serif;
      background: linear-gradient(135deg, #6a11cb, #2575fc); /* Soft Blue Gradient */
      color: #fff;
      padding: 50px;
      text-align: center;
      min-height: 80vh;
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
      background-color: #fff;
      padding: 20px;
      border-radius: 8px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      max-width: 500px;
      width: 100%;
      margin: 0 auto;
      color: #333;
    }

    label {
      display: block;
      font-size: 18px;
      margin: 10px 0 5px;
      text-align: left;
    }

    select,
    input[type="text"] {
      width: 100%;
      padding: 12px 15px;
      margin: 8px 0 20px 0;
      font-size: 16px;
      border-radius: 4px;
      border: 1px solid #ddd;
    }

    input[type="submit"] {
      padding: 12px 25px;
      background-color: #9c27b0; /* Purple background */
      color: white;
      border: none;
      border-radius: 4px;
      font-size: 18px;
      cursor: pointer;
    }

    input[type="submit"]:hover {
      background-color: #7b1fa2; /* Darker purple on hover */
    }

  </style>
</head>
<body>
  <%
    ArrayList<ExamsDto> list = new ExamsDao().selectAllExams();
    pageContext.setAttribute("list", list, 2);
  %>

  <h1>Select Exam Title</h1>

  <form action="finalupdateexams.jsp">
    <label for="examid">Select Exam Topic</label>
    <select name="examid" id="examid">
      <c:forEach items="${list}" var="e">
        <option value="${e.examid}">${e.topic}</option>
      </c:forEach>
    </select>

    <label for="topic">Enter New Topic</label>
    <input type="text" name="topic" id="topic" placeholder="Enter the new topic here" required />

    <input type="submit" value="Update Test" />
  </form>

</body>
</html>
