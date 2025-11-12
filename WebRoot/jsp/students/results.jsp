<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Results Options</title>
    <style>
        /* Basic Reset and Body Styling */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        /* Container for the links */
        .container {
            text-align: center;
            background-color: #ffffff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1);
            width: 300px;
        }

        h1 {
            margin-bottom: 20px;
            color: #333;
            font-size: 24px;
        }

        /* Style for the links */
        .link {
            display: block;
            width: 100%;
            padding: 15px;
            margin: 10px 0;
            font-size: 18px;
            color: white;
            background-color: #4CAF50; /* Green */
            text-decoration: none;
            border-radius: 5px;
            text-align: center;
            transition: background-color 0.3s ease;
        }

        .link:hover {
            background-color: #45a049; /* Darker green on hover */
        }

        .link:active {
            background-color: #3e8e41; /* Even darker green when clicked */
        }

    </style>
</head>
<body>

    <div class="container">
        <h1>Choose an Option</h1>
        <a href="resultforstudent.jsp" class="link">View Your Results</a>
        <a href="resultbyexam.jsp" class="link">View Results by Exam</a>
        <a href="resultofallexam.jsp" class="link">View All Exam Results</a>
    </div>

</body>
</html>
