<%@page import="com.online.jdbc.dto.ExamsDto"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.online.jdbc.dao.ExamsDao"%>
<%@page import="com.online.jdbc.dao.StudentDao"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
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
					<form action="resultforexam.jsp" class='form-box'>
						<input type="hidden" name="exams" value="${e.examid}" />
						<input type="submit" value="View Result" class='btn' />
					</form>
				</div>
			</div>

		</c:forEach>
	</div>
</body>
</html>




