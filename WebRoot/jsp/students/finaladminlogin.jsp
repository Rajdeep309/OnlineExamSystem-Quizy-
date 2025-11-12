<%@page import="com.online.jdbc.dto.ExamsDto"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.online.jdbc.dao.ExamsDao"%>
<%@page import="com.online.jdbc.dao.StudentDao"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%   
    StudentDao sdao = new StudentDao();
    String sname = sdao.adminLogin( request.getParameter("studid"),
            request.getParameter("password"));
    if (sname != null) {
       session.setAttribute("sname", sname);
       session.setAttribute("password", request.getParameter("password"));
       session.setAttribute("studid", request.getParameter("studid"));
       System.out.println( request.getParameter("studid")+"  the student id ");
       System.out.println("final admin login "+session.getAttribute("sname") + " " + session.getAttribute("studid") + " " + session.getAttribute("password"));
%>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <title>Exam Management</title>
    <style>
        /* Resetting default styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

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
            position: relative; /* Added to position the Back button */
        }

        h2 {
            font-size: 36px;
            margin-bottom: 20px;
            font-family: 'Verdana', sans-serif;
            color: #fff;
            text-shadow: 2px 2px 10px rgba(0, 0, 0, 0.5);
        }

        p {
            font-size: 18px;
            margin-bottom: 30px;
            font-family: 'Arial', sans-serif;
        }

        .option-btn {
            display: inline-block;
            padding: 15px 30px;
            margin: 15px;
            font-size: 20px;
            text-transform: uppercase;
            background-color: #9c27b0; /* Purple color */
            color: white;
            border: 2px solid #9c27b0;
            border-radius: 10px;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.3s ease-in-out;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.2);
        }

        .option-btn:hover {
            background-color: #7b1fa2; /* Darker Purple on Hover */
            transform: scale(1.1); /* Slight zoom effect */
        }

        .option-btn:active {
            transform: scale(1); /* Return to normal size on click */
        }

        /* Error message styles */
        .error-message {
            color: #ff5722; /* Bright Red color */
            font-size: 22px;
            font-weight: bold;
            text-transform: uppercase;
            margin-top: 40px;
            animation: slideInFromLeft 1s ease-out;
            font-family: 'Verdana', sans-serif;
        }

        /* Back button styles */
        .back-btn {
            position: absolute;
            top: 20px; /* Position it at the top */
            left: 20px; /* Position it to the left */
            background-color: #f44336; /* Red color */
            color: white;
            padding: 12px 25px;
            font-size: 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .back-btn:hover {
            background-color: #d32f2f; /* Darker Red on Hover */
        }

        /* Responsive Styles */
        @media (max-width: 768px) {
            h2 {
                font-size: 28px;
            }
            .option-btn {
                font-size: 18px;
                padding: 12px 25px;
            }
            .back-btn {
                font-size: 14px;
                padding: 10px 20px;
            }
        }

    </style>
</head>
<body>

<h2>Welcome to dear Admin</h2>
<p>Choose an option below:</p>

<!-- Navigation links styled as buttons -->
<a href="/OnlineTest/jsp/exams/insertexams.jsp" class="option-btn">Create Exam</a>
<a href="/OnlineTest/jsp/exams/deleteexams.jsp" class="option-btn">Delete Exam</a>
<a href="/OnlineTest/jsp/exams/viewexams.jsp" class="option-btn">View Exam</a>
<a href="/OnlineTest/jsp/exams/updateexams.jsp" class="option-btn">Update Exam</a>

<!-- Back Button -->
<form action="/OnlineTest/index.html" method="get">
    <button type="submit" class="back-btn">Back to Home</button>
</form>

<%
    } else {
%>
    <!-- Display error message if login failed -->
    <h1 class="error-message">Login Failed: Invalid User or Password</h1>
<%
    }
%>

</body>
</html>
