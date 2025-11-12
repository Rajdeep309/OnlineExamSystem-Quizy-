<%@page import="com.online.jdbc.dto.ResultDto"%>
<%@page import="com.online.jdbc.dto.QuestionsDto"%>
<%@page import="com.online.jdbc.dao.*"%>
<%@page import="java.util.ArrayList"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%  
    String eid =(String)session.getAttribute("examid");
    System.out.println("me yaha hu filanl result1 nd  eid :"+eid);
    int correct=0, wrong=0, total=0;
    ArrayList<QuestionsDto> qlist = (ArrayList<QuestionsDto>)session.getAttribute((String)session.getAttribute("examid"));
    System.out.println(eid);
    total = qlist.size();
    System.out.println("me yaha hu filanl result2 nd  eid :"+eid);
    System.out.println(qlist);
  
    if(qlist!=null&&qlist.size()!=0){
        for(QuestionsDto q : qlist){
            if(q.isAttempt()){
                if(q.isCorrect())
                    correct++;
                else
                    wrong++;
            }
        }
    }
    ResultDto rd = new ResultDto();
    rd.setExamId((String) session.getAttribute("examid"));
    rd.setRightAnswers(correct+"");
    rd.setWrongAnswers(wrong+"");
    rd.setStudentId((String)session.getAttribute("studid"));
    System.out.println(session.getAttribute("studid"));
    new ResultDao().insertResult(rd);
%>

<!-- LOGOUT BUTTON (Positioned at the top-right) -->
<form action="studentlogout.jsp" class="logout-form">
    <input type='submit' value='LOGOUT' class="logout-btn" />
</form>

<!-- BACK BUTTON (Positioned at the top-left) -->
<form action="finallogin.jsp" method="get">
    <input type="hidden" name="sname" value="<%= session.getAttribute("sname") %>" />
    <input type="hidden" name="password" value="<%= session.getAttribute("password") %>" />
    <input type="hidden" name="studid" value="<%= session.getAttribute("studid") %>" />
    <input type="submit" value="Back" class="back-btn" />
</form>

<!-- RESULTS CONTAINER -->
<div class="result-container">
    <h1>Test Submitted Successfully! Check Your Result:</h1>

    <!-- Result Stats -->
    <div class="result-stats">
        <h2>Total Questions: <%=total%></h2>
        <h2>Correct Answers: <%=correct%></h2>
        <h2>Wrong Answers: <%=wrong%></h2>
        <h2>Unattempted: <%=total - (correct + wrong)%></h2>
    </div>

    <!-- Feedback -->
    <div class="feedback">
        <p>
            <strong>Well done!</strong> You have completed the exam. Take a moment to review your results and continue your learning journey!
        </p>
    </div>

    <!-- Leaderboard Link -->
    <div class="leaderboard-link">
        <a href="leaderboard.jsp" class="leaderboard-btn">View Leaderboard</a>
    </div>
</div>

<style>
* {
    padding: 0;
    margin: 0;
    box-sizing: border-box;
}

/* Apply a modern and clean font family */
body {
    font-family: 'Roboto', sans-serif;
    background-color: #f7f7f7;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    color: #333;
}

/* Logout button styling */
.logout-form {
    position: absolute;
    top: 20px;
    right: 20px;
}

.logout-btn {
    padding: 12px 24px;
    font-size: 18px;
    background-color: #FF6347;
    color: white;
    border: none;
    border-radius: 30px;
    cursor: pointer;
    transition: background-color 0.3s ease, transform 0.3s ease;
}

.logout-btn:hover {
    background-color: #FF4500;
    transform: translateY(-3px);
}

/* Back button styling */
.back-btn {
    padding: 12px 24px;
    font-size: 18px;
    background-color: #4CAF50;
    color: white;
    border: none;
    border-radius: 30px;
    cursor: pointer;
    transition: background-color 0.3s ease, transform 0.3s ease;
    position: absolute;
    top: 20px;
    left: 20px;
}

.back-btn:hover {
    background-color: #45a049;
    transform: translateY(-3px);
}

/* Result container styling */
.result-container {
    background-color: #fff;
    border-radius: 15px;
    padding: 40px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
    max-width: 600px;
    width: 100%;
    text-align: center;
    animation: fadeIn 1s ease-out;
}

/* Animation for fade-in effect */
@keyframes fadeIn {
    0% {
        opacity: 0;
        transform: translateY(30px);
    }

    100% {
        opacity: 1;
        transform: translateY(0);
    }
}

h1 {
    color: #FF6347;
    font-size: 36px;
    font-weight: bold;
    margin-bottom: 20px;
}

h2 {
    font-size: 24px;
    margin-bottom: 10px;
    color: #333;
}

.result-stats h2 {
    font-size: 22px;
    font-weight: normal;
    color: #FF4500;
    margin-bottom: 15px;
}

/* Feedback section styling */
.feedback {
    margin-top: 30px;
    font-size: 18px;
    color: #4CAF50;
}

.feedback strong {
    color: #FF6347;
}

/* Leaderboard button section styling */
.leaderboard-link {
    margin-top: 30px;
}

.leaderboard-btn {
    font-size: 20px;
    padding: 10px 20px;
    background-color: #4CAF50;
    color: white;
    border: none;
    border-radius: 30px;
    cursor: pointer;
    text-decoration: none;
    transition: background-color 0.3s ease, transform 0.3s ease;
}

.leaderboard-btn:hover {
    background-color: #45a049;
    transform: translateY(-3px);
}

/* Google Font import (Roboto font) */
@import url('https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap');
</style>

<%
    if(qlist==null||qlist.size()==0){
%>
   <h4>NO QUESTIONS ARE AVAILABLE AT NOW</h4>
<%
    }
%>

</body>
</html>
