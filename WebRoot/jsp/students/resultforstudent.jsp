<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.util.List" %>
<%@ page import="com.online.jdbc.dao.ResultDao" %>
<%@ page import="com.online.jdbc.dto.ResultDto" %>
 
<!DOCTYPE html>
<html lang="en">
<head> 
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Leaderboard</title>
    <style> 
        /* Super CSS Styling for the leaderboard */
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f7f8fc;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #333;
        }

        h1 {
            text-align: center;
            font-size: 2.5em;
            color: #4CAF50;
            margin-bottom: 20px;
        }

        .container {
            width: 80%;
            max-width: 1200px;
            padding: 20px;
            background-color: #ffffff;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
        }

        .table-wrapper {
            max-height: 500px; /* Set the max height for scrollable table */
            overflow-y: auto;  /* Enable vertical scrolling */
            overflow-x: auto;  /* Enable horizontal scrolling if needed */
            margin-top: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            padding: 12px 15px;
            text-align: left;
        }

        th {
            background-color: #007BFF;
            color: white;
            font-size: 1.1em;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        tr:hover {
            background-color: #f1f1f1;
            cursor: pointer;
        }

        td {
            font-size: 1em;
            color: #555;
        }

        .footer {
            text-align: center;
            margin-top: 40px;
            color: #888;
            font-size: 0.9em;
        }

        /* Add responsive design */
        @media screen and (max-width: 768px) {
            table {
                font-size: 0.9em;
            }

            th, td {
                padding: 8px 10px;
            }

            .container {
                width: 95%;
            }
        }

        /* Additional Styling for Table Interaction */
        .table-wrapper {
            overflow-x: auto;
        }

    </style>
</head>
<body>

    <div class="container">
        <h1>Leaderboard</h1>

        <div class="table-wrapper">
            <%
                // Initialize the DAO
                ResultDao resultDao = new ResultDao();
                List<ResultDto> results = resultDao.getResultsByStudent((String) session.getAttribute("studid")); // Fetching results for a specific exam using session's examid
            %>

            <table>
                <thead>
                    <tr>
                        <th>Test ID</th>
                        <th>Student ID</th>
                        <th>Exam ID</th>
                        <th>Right Answers</th>
                        <th>Wrong Answers</th>
                        <th>Exam Date</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="result" items="<%= results %>">
                        <tr>
                            <td>${result.testId}</td>
                            <td>${result.studentId}</td>
                            <td>${result.examId}</td>
                            <td>${result.rightAnswers}</td>
                            <td>${result.wrongAnswers}</td>
                            <td>${result.examDate}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>

        <div class="footer">
            <p>&copy; 2025 Online Exam System. All rights reserved.</p>
        </div>
    </div>

</body>
</html>
s