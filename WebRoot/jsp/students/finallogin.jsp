<%@page import="com.online.jdbc.dto.ExamsDto"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.online.jdbc.dao.ExamsDao"%>
<%@page import="com.online.jdbc.dao.StudentDao"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%  
    StudentDao sdao = new StudentDao();
    String sname = sdao.studentLogin(request.getParameter("studid"),
            request.getParameter("password"));
    if (sname != null) {
        session.setAttribute("sname", sname);
        session.setAttribute("studid", request.getParameter("studid"));
        session.setAttribute("password", request.getParameter("password"));
        System.out.println(request.getParameter("studid") + " the student id ");
%>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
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
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            color: #fff;
            padding: 50px;
            text-align: center;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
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
            background-color: #9c27b0;
            color: white;
            border: 2px solid #9c27b0;
            border-radius: 10px;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.3s ease-in-out;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.2);
        }

        .option-btn:hover {
            background-color: #7b1fa2;
            transform: scale(1.1);
        }

        .option-btn:active {
            transform: scale(1);
        }

        /* Profile icon with gradient background and hover effect */
        .profile-icon {
            position: absolute;
            top: 20px;
            right: 20px;
            width: 70px;
            height: 70px;
            background: linear-gradient(135deg, #ff4081, #7b1fa2);
            color: white;
            display: flex;
            justify-content: center;
            align-items: center;
            border-radius: 50%;
            font-size: 30px;
            cursor: pointer;
            transition: background-color 0.3s ease-in-out, transform 0.3s ease-in-out;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.2);
        }

        .profile-icon:hover {
            background: linear-gradient(135deg, #7b1fa2, #ff4081);
            transform: scale(1.1);
        }

        .profile-icon span {
            font-weight: bold;
        }

        /* Profile details modal with smooth transition */
        .profile-details {
            display: none;
            position: absolute;
            top: 100px;
            right: 20px;
            background-color: #fff;
            color: #333;
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.2);
            width: 300px;
            text-align: left;
            animation: fadeIn 0.5s ease-out;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .profile-details h3 {
            font-size: 24px;
            margin-bottom: 10px;
            color: #9c27b0;
            font-weight: bold;
        }

        .profile-details p {
            font-size: 16px;
            margin-bottom: 10px;
        }

        /* Close button for profile modal */
        .close-btn {
            padding: 12px 24px;
            background-color: #9c27b0;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            margin-top: 10px;
            width: 100%;
            text-align: center;
            transition: background-color 0.3s ease;
        }

        .close-btn:hover {
            background-color: #7b1fa2;
        }

        /* Style for the logout button */
        form input[type="submit"] {
            background-color: #FF4C4C;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s ease;
            margin-top: 10px;
        }

        form input[type="submit"]:hover {
            background-color: #FF1A1A;
        }

        /* Style for the Back Button */
        .back-btn {
            position: absolute;
            top: 20px;
            left: 20px;
            background-color: #FF5722;
            color: white;
            padding: 12px 20px;
            font-size: 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .back-btn:hover {
            background-color: #e64a19;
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

            .profile-details {
                width: 250px;
            }

            .profile-icon {
                width: 55px;
                height: 55px;
                font-size: 26px;
            }

            .back-btn {
                font-size: 14px;
                padding: 10px 20px;
            }
        }
    </style>
</head>

<body>

    <!-- Profile Icon -->
    <div class="profile-icon" onclick="toggleProfileDetails()">
        <span><%= session.getAttribute("sname").toString().toUpperCase().charAt(0) %></span>
        <!-- First letter of the name -->
    </div>

    <!-- Profile Details Modal -->
    <div id="profileDetails" class="profile-details">
        <h3>Profile Details</h3>
        <p><strong>Name:</strong> <%= session.getAttribute("sname") %></p>
        <p><strong>ID:</strong> <%= session.getAttribute("studid") %></p>
        <button class="close-btn" onclick="toggleProfileDetails()">Close</button>
        <form action="studentlogout.jsp">
            <input type="submit" value="Logout">
        </form>
    </div>

    <!-- Back Button -->
    <form action="/OnlineTest/index.html" method="get">
        <button type="submit" class="back-btn">Back to Home</button>
    </form>

    <h2>Welcome <%= ((String) session.getAttribute("sname")).toUpperCase() %></h2>
    <p>Choose an option below:</p>

    <a href="selectexam.jsp" class="option-btn">Take Exam</a>
    <a href="results.jsp" class="option-btn">View Results</a>
    <a href="resource.jsp" class="option-btn">Resources</a>

    <%
        } else {
    %>
    <h1 style="color: red; text-align: center;">Login Failed: Invalid User or Password</h1>
    <%
        response.sendRedirect("studentlogin.jsp?error=true");
        }
    %>

    <script>
        // Function to toggle the visibility of the profile details modal
        function toggleProfileDetails() {
            var modal = document.getElementById('profileDetails');
            modal.style.display = (modal.style.display === "block") ? "none" : "block";
        }
    </script>

</body>

</html>
