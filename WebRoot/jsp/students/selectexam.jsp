<%@page import="com.online.jdbc.dto.ExamsDto"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.online.jdbc.dao.ExamsDao"%>
<%@page import="com.online.jdbc.dao.StudentDao"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<% 
	StudentDao sdao = new StudentDao();
	String sname = (String)session.getAttribute("sname");
	if (sname != null) {
	   session.setAttribute("sname", sname);
	   /* session.setAttribute("studid", request.getParameter("studid")); */
	   System.out.println( request.getParameter("studid")+" the student id ");
%> 
 
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Active Exams</title>
<style>
* {
	padding: 0;
	margin: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background: linear-gradient(45deg, #00bcd4, #8e44ad);

	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh;
}

.container {
	width: 80%;
	max-width: 1100px;
	padding: 40px;
	background-color: #ffffff;
	border-radius: 15px;
	box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
	text-align: center;
	overflow-y: auto; /* Add this */
	max-height: 90vh; /* Add this */
}

h2, h3 {
	font-size: 30px;
	color: #333;
	font-weight: bold;
	margin-bottom: 20px;
}

h3 {
	font-size: 24px;
	color: #666;
}

.exam-container {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 15px 20px;
	margin: 10px 0;
	border-radius: 10px;
	box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
	transition: all 0.3s ease;
	background-color: #f7f9fc;
}

.exam-container:hover {
	transform: translateY(-5px);
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
}

.exam-topic {
	width: 70%;
	font-size: 20px;
	font-weight: 600;
	color: #444;
	text-align: left;
}

.exam-btn-container {
	width: 25%;
	display: flex;
	justify-content: center;
}

.exam-container .btn {
	padding: 12px 20px;
	font-size: 16px;
	color: #fff;
	background-color: #28a745;
	border: none;
	border-radius: 8px;
	cursor: pointer;
	transition: background-color 0.3s ease, transform 0.2s ease;
	width: 100%;
}

.exam-container .btn:hover {
	background-color: #218838;
	transform: scale(1.05);
}

footer {
	margin-top: 30px;
	font-size: 14px;
	color: #aaa;
}

@media screen and (max-width: 768px) {
	.container {
		width: 90%;
		padding: 25px;
	}

	.exam-container {
		font-size: 16px;
		flex-direction: column;
		align-items: flex-start;
	}

	.exam-container .exam-topic {
		width: 100%;
		margin-bottom: 10px;
	}

	.exam-btn-container {
		width: 100%;
	}
}

</style>
</head>
<body>

	<div class='container'>
		<h2>Welcome, <%=sname%></h2>
		<h3>Active Exams</h3>
		<%
			ArrayList<ExamsDto> list = new ExamsDao().selectAllExams();
				pageContext.setAttribute("list", list);
				session.setAttribute("sid", request.getAttribute("sid"));
		%>
		<c:forEach items="${list}" var="e" varStatus="status">

			<div class='exam-container'>
				<span class='sno'>${status.count}</span> 
				<span class='exam-topic'>${e.topic}</span>
				<div class='exam-btn-container'>
					<form action="startexam.jsp" class='form-box'>
						<input type="hidden" name="examid" value="${e.examid}" />
						<input type="hidden" name="isnew" value="1" />
						<input type="submit" value="Start Exam" class='btn' />
					</form>
				</div>
			</div>

		</c:forEach>
	</div>

	<%
		} else {
	%>
	<h1 style="color: red; text-align: center;">Loginss Failed: Invalid User or Password</h1>
	<%
		}
	%>

</body>
</html>
<!-- <style>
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
</style> -->

