<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Logout</title>
    <style>
        /* Basic styling for the body */
        body, html {
            height: 100%;
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
        }

        /* Style for the logout message container */
        #logoutMessage {
            width: 100%;
            text-align: center;
            margin-top: 50px; /* Add some space from the top */
        }

        /* Style for the messages */
        h1 i {
            font-size: 24px;
            color: #333;
        }

        /* Style for the success message */
        h1 i.logout-success {
            color: #4CAF50; /* Green for success */
        }

        /* Style for the expired session message */
        h1 i.session-expired {
            color: #FF6347; /* Tomato red for session expired */
        }
    </style>
</head>
<body>
    <div id="logoutMessage">
        <%  
            if (session != null) {
                session.invalidate(); 
        %>
                <h1><i class="logout-success">Logout successfully!</i></h1>
        <%  
            } else { 
        %>
                <h1><i class="session-expired">Your session has already been expired.</i></h1>
        <%  
            } 
        %>
    </div>

    <jsp:include page="studentlogin.jsp" />
</body>
</html>
