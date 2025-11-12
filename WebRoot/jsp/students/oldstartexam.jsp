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
    if (qlist == null || request.getParameter("isnew")!=null) {
        QuestionDao qDao = new QuestionDao();
        qlist = qDao.selectAllQuestions(eid);
        Collections.sort(qlist);
        session.setAttribute(eid, qlist);
        session.setAttribute("slist", qlist);
        session.setAttribute("current", 0);
        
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
    <style>
       
* {
	padding: 0;
	margin: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Arial', sans-serif;
	color: #fff;
	height: 100vh;
	background: linear-gradient(45deg, #4e73df, #1cc88a);
	display: flex;
	justify-content: center;
	align-items: center;
	overflow: hidden;
}

.container {
	display: grid;
	grid-template-columns: 2fr 1fr;
	gap: 30px;
	max-width: 1200px;
	padding: 50px;
	background: rgba(255, 255, 255, 0.1);
	border-radius: 12px;
	backdrop-filter: blur(10px);
	box-shadow: 0px 0px 20px rgba(0, 0, 0, 0.2);
	animation: fadeIn 1s ease-out;
}

.question-container {
	background-color: rgba(0, 0, 0, 0.7);
	border-radius: 12px;
	padding: 40px;
	box-shadow: 0 0 15px rgba(0, 0, 0, 0.4);
	animation: slideIn 1.5s ease-out;
}

.question {
	font-size: 22px;
	font-weight: bold;
	color: #ecf0f1;
	margin-bottom: 20px;
	text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.4);
	animation: fadeInUp 1.2s ease-out;
}

.box {
	margin-bottom: 16px;
	margin-left: 20px;
	position: relative;
	animation: fadeIn 1.5s ease-out;
}

.option-label {
	font-size: 18px;
	font-weight: 600;
	color: #ecf0f1;
	margin-left: 10px;
}

.form-box {
	display: flex;
	align-items: center;
	justify-content: center;
}

.btn-box {
	display: flex;
	align-items: center;
	justify-content: space-between;
	gap: 20px;
}

.pre-btn,.next-btn {
	padding: 12px 20px;
	border: none;
	background: #2980b9;
	color: #fff;
	font-size: 18px;
	border-radius: 6px;
	cursor: pointer;
	transition: transform 0.3s ease, background-color 0.3s ease;
	box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
}

.pre-btn:hover,.next-btn:hover {
	background: #3498db;
	transform: translateY(-5px);
}

.all-question-container {
	padding: 30px 20px;
	display: grid;
	gap: 10px;
	grid-template-columns: repeat(3, 1fr);
	background-color: #2c3e50;
	border-radius: 12px;
	box-shadow: 0 0 15px rgba(0, 0, 0, 0.4);
	max-height: 100vh;
	overflow-y: auto;
	animation: slideInUp 2s ease-out;
}

.question-btn {
	width: 50px;
	height: 50px;
	background-color: #f39c12;
	border: none;
	color: white;
	font-size: 18px;
	font-weight: bold;
	border-radius: 8px;
	cursor: pointer;
	transition: transform 0.3s ease, background-color 0.3s ease;
}

.question-btn:hover {
	background-color: #e67e22;
	transform: translateY(-5px);
}

/* Keyframes for animations */
@
keyframes fadeIn { 0% {
	opacity: 0;
	transform: translateY(30px);
}

100%
{
opacity


:

 

1;
transform


:

 

translateY


(0);
}
}
@
keyframes fadeInUp { 0% {
	opacity: 0;
	transform: translateY(20px);
}

100%
{
opacity


:

 

1;
transform


:

 

translateY


(0);
}
}
@
keyframes slideIn { 0% {
	opacity: 0;
	transform: translateX(-30px);
}

100%
{
opacity


:

 

1;
transform


:

 

translateX


(0);
}
}
@
keyframes slideInUp { 0% {
	opacity: 0;
	transform: translateY(30px);
}
100%
{
opacity


:

 

1;
transform


:

 

translateY


(0);
}
}
    </style>
</head>
<body>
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
                    <input type="submit" value="Previous" ${n==1 ? "disabled" : ""} name="btn" class="pre-btn" />
                    <input type="submit" value="Next" ${n==total ? "disabled" : ""} name="btn" class="next-btn" />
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
</body>
</html>
