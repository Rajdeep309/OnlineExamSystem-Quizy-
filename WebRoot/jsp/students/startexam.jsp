<%@page import="com.online.jdbc.dto.QuestionsDto"%>
<%@page import="java.util.*"%>
<%@page import="com.online.jdbc.dao.QuestionDao"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<%
    // Retrieve examid from request or session
    String eid = request.getParameter("examid");
    if (eid == null) {
        eid = (String) session.getAttribute("examid");
    }
    session.setAttribute("examid", eid);
 
    // Check for valid session (login status)
    if (eid == null && session.getAttribute("sname") == null) {
        out.print("<h1 style='color: red;'>Error: Please login before starting test</h1>");
        request.getRequestDispatcher("studentlogin.jsp").include(request, response);
        return;
    }

    // Handle question list retrieval and session management
    int n = 1;
    Integer current = (Integer) session.getAttribute("current");
    ArrayList<QuestionsDto> qlist = (ArrayList<QuestionsDto>) session.getAttribute(eid);

    // Fetch question list if not already in session
    if (qlist == null || request.getParameter("isnew") != null) {
        QuestionDao qDao = new QuestionDao();
        qlist = qDao.selectAllQuestions(eid);
        System.out.println(qlist.size() + " is the size of the list");
        Collections.sort(qlist);
        session.setAttribute(eid, qlist);
        session.setAttribute("slist", qlist);
        session.setAttribute("current", 0);
    }

    // Check if the list is empty or null, redirect to empty.jsp if true
    if (qlist == null || qlist.size() == 0) {
        response.sendRedirect("empty.jsp");
        return;
    }

    int total = qlist.size();
    if (total == 0) {
        response.sendRedirect("result.jsp");
        return;
    }

    // Process the answer selection and question navigation
    String option = request.getParameter("option");
    if (option != null) {
        current = (Integer) session.getAttribute("current");
        QuestionsDto qDto = qlist.get(current - 1);
        qDto.setAttempt(true);
        qDto.setCorrect(qDto.getAnswer().equalsIgnoreCase(option));
        // Save the selected option
        qDto.setAnswer(option); // This line stores the selected option
    }

    String btn = request.getParameter("btn");
    if (btn != null) btn = btn.toUpperCase();
    if (btn != null) {
        if (btn.equals("PREVIOUS")) {
            n = current - 1;
        } else if (btn.equals("NEXT")) {
            n = current + 1;
        } else if (btn.equals("SUBMIT")) {
            response.sendRedirect("result.jsp");
            return;
        } else {
            n = Integer.parseInt(btn);
        }
    }

    // Set current question and total for page context
    QuestionsDto qDto = qlist.get(n - 1);
    session.setAttribute("current", n);
    pageContext.setAttribute("qDto", qDto);
    pageContext.setAttribute("total", total);
    session.setAttribute("n", n);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Creative Exam Page</title>
    <link rel="stylesheet" type="text/css" href="style.css">
    <style>
        #timer {
            position: fixed;
            top: 10px;
            right: 10px;
            font-size: 20px;
            font-weight: bold;
            background-color: rgba(0, 0, 0, 0.6);
            color: white;
            padding: 5px 10px;
            border-radius: 5px;
        }
    </style>
</head>
<body>
    <div id="timer"></div> <!-- Timer display -->
    <div class="container">
        <div class="question-container">
            <p class="question">Q${n}: ${qDto.que}</p>
            <form action="startexam.jsp">
                <div class="box">
                    <input type="radio" name="option" value="a" 
                        <c:if test="${qDto.answer == 'a'}">checked</c:if> /> 
                        <span class="option-label">${qDto.a}</span>
                </div>
                <div class="box">
                    <input type="radio" name="option" value="b" 
                        <c:if test="${qDto.answer == 'b'}">checked</c:if> /> 
                        <span class="option-label">${qDto.b}</span>
                </div>
                <div class="box">
                    <input type="radio" name="option" value="c" 
                        <c:if test="${qDto.answer == 'c'}">checked</c:if> /> 
                        <span class="option-label">${qDto.c}</span>
                </div>
                <div class="box">
                    <input type="radio" name="option" value="d" 
                        <c:if test="${qDto.answer == 'd'}">checked</c:if> /> 
                        <span class="option-label">${qDto.d}</span>
                </div>
                <div class="btn-box">
                    <input type="submit" value="Previous" ${n == 1 ? "disabled" : ""} name="btn" class="pre-btn" />
                    <input type="submit" value="Next" ${n == total ? "disabled" : ""} name="btn" class="next-btn" />
                    <input type="submit" value="Submit" name="btn" class="next-btn" />
                </div>
            </form>
        </div>

        <div class="all-question-container">
            <c:forEach items="${slist}" var="q">
                <form action="" class="form-box">
                    <input type="submit" value="${q.qid}" name="btn" class="btn question-btn" />
                </form>
            </c:forEach>
        </div>
    </div>

    <script>
        // Initialize timer variable (30 seconds)
        var timerDuration = 300; // Timer in seconds (30 seconds)

        // Retrieve the timer value from the session or set it to the default
        if (!sessionStorage.getItem("timer")) {
            sessionStorage.setItem("timer", timerDuration);
        }

        var timer = parseInt(sessionStorage.getItem("timer"));

        // Function to update the timer display
        function updateTimerDisplay() {
            var minutes = Math.floor(timer / 60);
            var seconds = timer % 60;
            document.getElementById('timer').textContent = minutes + ":" + (seconds < 10 ? "0" + seconds : seconds);

            // Decrease the timer by 1 second
            if (timer > 0) {
                timer--;
                sessionStorage.setItem("timer", timer); // Save updated timer value to sessionStorage
            } else {
                // Automatically submit the exam when timer reaches 0 without asking for confirmation
                window.location.href = "result.jsp"; // Redirect to the result page
            }
        }

        // Update the timer display every second
        setInterval(updateTimerDisplay, 1000);

        // Reset the timer when the page reloads
        window.onload = function() {
            if (!sessionStorage.getItem("timer")) {
                sessionStorage.setItem("timer", timerDuration); // Reset the timer to 30 seconds when the page is loaded
            }
        };
    </script>
</body>
</html>
