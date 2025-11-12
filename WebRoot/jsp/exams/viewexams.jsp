<%@page import="com.online.jdbc.dao.ExamsDao"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.online.jdbc.dto.ExamsDto"%>
<%@page errorPage="error.jsp" %>
<%@ taglib prefix='c' uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>  
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>View Exams</title>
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

  /* Table Styling */
  table {
    width: 100%;  /* Ensure table spans the width of the container */
    max-width: 900px;  /* Set a max-width for larger screens */
    margin-top: 30px;
    border-collapse: collapse;
    background-color: #fff;
    color: #333;
    border-radius: 8px;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
  }

  th, td {
    padding: 16px 20px;
    text-align: center;
    border: 1px solid #ddd; /* Add border for cells */
    font-size: 16px;
  }

  th {
    background-color: #9c27b0; /* Purple header */
    color: white;
    font-size: 18px;
  }

  td {
    font-size: 16px;
    word-wrap: break-word;
  }

  tr:nth-child(even) {
    background-color: #f9f9f9; /* Alternating row colors */
  }

  tr:hover {
    background-color: #e1bee7; /* Light purple hover effect */
    cursor: pointer;
  }

  /* Centering table on the page */
  .table-container {
    width: 100%;
    display: flex;
    justify-content: center;
    padding: 10px 0;
  }

  /* Responsive Styles */
  @media (max-width: 768px) {
    h1 {
      font-size: 28px;
    }

    table {
      width: 100%;
      font-size: 14px;
    }

    th, td {
      padding: 12px;
    }
  }

</style>


</head>
<body>

  <%
    // Retrieve all exams from the database
    ArrayList<ExamsDto> list = new ExamsDao().selectAllExams();
    pageContext.setAttribute("list", list, 2);
  %>

  <h1>Available Exams</h1>

  <!-- Centering the table -->
  <div class="table-container">
    <!-- Display exams in a table -->
    <table>
      <thead>
        <tr>
          <th>Exam ID</th>
          <th>Exam Topic</th>
        </tr>
      </thead>
      <tbody>
        <!-- Loop through the list of exams and display each in a row -->
        <c:forEach items="${list}" var="exam">
          <tr>
            <td>${exam.examid}</td>
            <td>${exam.topic}</td>
          </tr>
        </c:forEach>
      </tbody>
    </table>
  </div>

</body>
</html>
