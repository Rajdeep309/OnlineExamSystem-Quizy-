<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Success</title>
    <style>
        /* Style the body */
        body {
            font-family: Arial, sans-serif;
            background-color: #f9f9f9;
            margin: 0;
            padding: 0;
            text-align: center;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh; /* Center content vertically */
        }

        /* Container for centering the content */
        .content {
            padding: 20px;
            background-color: #ffffff;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
            width: 90%;
            max-width: 500px; /* Limit the width */
        }

        /* Style the first h1 - Success message */
        h1:first-of-type {
            color: green;
            font-size: 2em;
            margin-bottom: 20px;
        }

        /* Style the second h1 - ID message */
        h1:last-of-type {
            color: blue;
            font-size: 1.8em;
            margin-bottom: 20px;
        }

        /* Style for the button */
        input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            font-size: 1em;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>

    <div class="content">
        <h1>Registration Successful</h1>
        <h1>Your ID is <%= request.getAttribute("id") %>, don't forget your ID.</h1>
        <form action="studentlogin.jsp">
            <input type="submit" value="Okay!!">
        </form>
    </div>

</body>
</html>
