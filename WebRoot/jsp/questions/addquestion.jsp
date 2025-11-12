
<%@ page import="com.online.jdbc.dao.ExamsDao" %>
<%@ page import="com.online.jdbc.dto.ExamsDto" %>
<%@ page import="com.online.jdbc.exception.DBException" %>
<%@ page errorPage="error.jsp" %>
 
<html>
<head> 
    <title>Add New Question</title>
    <style> 
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 60%;
            margin: 0 auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: #333;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            font-size: 14px;
            color: #555;
        }

        input[type='text'], input[type='radio'] {
            width: 100%;
            padding: 10px;
            margin: 5px 0 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        input[type='submit'] {
            background-color: #4CAF50;
            color: white;
            border: none;
            padding: 10px 20px;
            cursor: pointer;
            border-radius: 4px;
            font-size: 16px;
        }

        input[type='submit']:hover {
            background-color: #45a049;
        }

        .radio-options {
            display: flex;
            justify-content: space-around;
            margin-top: 10px;
        }

        .radio-options label {
            font-size: 16px;
            color: #555;
        }

        .back-btn {
            display: block;
            width: 100%;
            text-align: center;
            margin-top: 20px;
            text-decoration: none;
            padding: 10px;
            background-color: #f44336;
            color: white;
            font-weight: bold;
            border-radius: 4px;
        }

        .back-btn:hover {
            background-color: #e53935;
        }

        /* Finish button styling */
        .finish-btn {
            position: fixed;
            bottom: 20px;
            right: 20px;
            background-color: #2196F3;
            color: white;
            font-weight: bold;
            padding: 10px 20px;
            border-radius: 4px;
            text-decoration: none;
            font-size: 16px;
        }

        .finish-btn:hover {
            background-color: #1976D2;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Add New Question in: <em>${application.topic}</em></h2><br/>
        <form action="http://localhost:8081/OnlineTest/jsp/questions/finaladdquestion.jsp" method="post">
            <div class="form-group">
                <label for="que">Question Title:</label>
                <input type="text" name="que" id="que" required/>
            </div>

            <div class="form-group">
                <label for="a">Option 1:</label>
                <input type="text" name="a" id="a" required/>
            </div>

            <div class="form-group">
                <label for="b">Option 2:</label>
                <input type="text" name="b" id="b" required/>
            </div>

            <div class="form-group">
                <label for="c">Option 3:</label>
                <input type="text" name="c" id="c" required/>
            </div>

            <div class="form-group">
                <label for="d">Option 4:</label>
                <input type="text" name="d" id="d" required/>
            </div>

            <div class="form-group">
                <strong>Choose Correct Option:</strong>
                <div class="radio-options">
                    <label><input type="radio" name="answer" value="A" required/> Option1</label>
                    <label><input type="radio" name="answer" value="B" required/> Option2</label>
                    <label><input type="radio" name="answer" value="C" required/> Option3</label>
                    <label><input type="radio" name="answer" value="D" required/> Option4</label>
                </div>
            </div>

            <div class="form-group">
                <input type="submit" value="+ Add"/>
            </div>
        </form>
    </div>

    <!-- Finish Button -->
    <a href="/OnlineTest/jsp/exams/insertexams.jsp" class="finish-btn">Finish</a>
</body>
</html>
