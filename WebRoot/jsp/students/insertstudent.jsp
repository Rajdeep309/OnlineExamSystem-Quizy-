<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">
<html>
  <head>
    <title>Create New Student Account</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f0f2f5;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 30%;
            margin: 0 auto;
            padding: 30px;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            margin-top: 100px;
            text-align: center;
        }

        h1 {
            color: #333;
            font-size: 28px;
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
            background-color: #007bff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        input[type='submit']:hover {
            background-color: #0056b3;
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
    </style>
  </head>

  <body>
    <div class="container">
        <h1>Create New Student Account</h1>
        <form action="finalinsertstudent.jsp" method="post">
            <!-- <div class="form-group">
                <label for="studid">Student Id:</label>
                <input type="text" name="studid" id="studid" required />
            </div> -->
            <div class="form-group">
                <label for="sname">Student Name:</label>
                <input type="text" name="sname" id="sname" required />
            </div>
            <div class="form-group">
                <label for="password">Password:</label>
                <input type="text" name="password" id="password" required />
            </div>
            <input type="submit" value="Create Account" />
        </form>
    </div>
  </body>
</html>
