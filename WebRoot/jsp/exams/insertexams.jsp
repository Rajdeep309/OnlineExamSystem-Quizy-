<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <title>Create New Exam</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #6a11cb, #2575fc); /* Soft Blue Gradient */
            margin: 0;
            padding: 0;
            color: #fff;
            position: relative; /* Add relative positioning to allow absolute positioning inside */
        }

        .container {
            width: 50%;
            margin: 0 auto;
            padding: 30px;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            margin-top: 80px;
            text-align: center;
            color: #333;
        }

        h1 {
            color: #495057;
            font-size: 24px;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
            width: 100%;
        }

        label {
            font-size: 16px;
            color: #495057;
            display: block;
            margin-bottom: 8px;
        }

        input[type='text'] {
            width: 80%;
            padding: 12px;
            font-size: 16px;
            color: #495057;
            border: 2px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
            margin-bottom: 15px;
            transition: border-color 0.3s;
        }

        input[type='text']:focus {
            border-color: #007bff;
            outline: none;
        }

        input[type='submit'] {
            width: 80%;
            padding: 12px;
            font-size: 16px;
            color: white;
            background-color: #9c27b0; /* Purple background */
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        input[type='submit']:hover {
            background-color: #7b1fa2; /* Darker purple on hover */
        }

        input[type='submit']:focus {
            outline: none;
        }

        .form-group input {
            display: block;
            margin: 0 auto;
        }

        @media screen and (max-width: 768px) {
            .container {
                width: 90%;
                padding: 20px;
            }

            input[type='text'], input[type='submit'] {
                width: 90%;
            }
        }

        /* Styling the "Back" button */
        .back-button {
            position: absolute;
            top: 20px; /* Position it at the top */
            left: 20px; /* Position it to the left */
            background-color: #28a745; /* Green color */
            color: white;
            padding: 10px 20px;
            font-size: 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .back-button:hover {
            background-color: #218838; /* Darker green on hover */
        }
    </style>
  </head>

  <body>
    <div class="container">
        <h1>Create New Exam</h1>
        <form action="finalinsertexams.jsp" method="post">
            <div class="form-group">
                <label for="examid">Exam Id:</label>
                <input type="text" name="examid" id="examid" required />
            </div>
            <div class="form-group">
                <label for="topic">Topic Name:</label>
                <input type="text" name="topic" id="topic" required />
            </div>
            <input type="submit" value="Create Exam" />
        </form>
    </div>

    <!-- Back Button -->
    <div>
        <form action="/OnlineTest/jsp/students/finaladminlogin.jsp" method="post">
            <input type="hidden" name="sname" value="<%= session.getAttribute("sname") %>" />
            <input type="hidden" name="studid" value="<%= session.getAttribute("studid") %>" />
            <input type="hidden" name="password" value="<%= session.getAttribute("password") %>" />
            <button type="submit" class="back-button">Back</button>
        </form>
        <%
            System.out.println(session.getAttribute("sname") + " " + session.getAttribute("studid") + " " + session.getAttribute("password"));
        %>
    </div>
  </body>
</html>
