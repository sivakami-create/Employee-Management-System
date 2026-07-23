<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Employee</title>

<style>

body{
font-family:Arial;
background:#f2f2f2;
}

.container{

width:400px;
margin:auto;
margin-top:60px;
padding:30px;
background:white;
border-radius:10px;
box-shadow:0px 0px 10px gray;

}

input{

width:100%;
padding:10px;
margin:10px 0;

}

input[type=submit]{

background:green;
color:white;
border:none;
cursor:pointer;

}

input[type=submit]:hover{

background:darkgreen;

}

a{

text-decoration:none;

}

</style>

</head>

<body>

<div class="container">

<h2>Add Employee</h2>

<form action="EmployeeServlet" method="get">

<input type="hidden" name="action" value="insert">

Employee Name

<input type="text" name="name" required>

Department

<input type="text" name="department" required>

Salary

<input type="number" step="0.01" name="salary" required>

<input type="submit" value="Save Employee">

</form>

<br>

<a href="index.jsp">Back to Home</a>

</div>

</body>
</html>