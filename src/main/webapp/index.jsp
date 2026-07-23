<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Management System</title>

<style>

body{
font-family:Arial;
background:#f2f2f2;
text-align:center;
margin-top:80px;
}

.container{

width:450px;
margin:auto;
padding:30px;
background:white;
border-radius:10px;
box-shadow:0px 0px 10px gray;

}

a{

display:block;
padding:12px;
margin:15px;
background:#007bff;
color:white;
text-decoration:none;
border-radius:5px;
font-size:18px;

}

a:hover{

background:#0056b3;

}

</style>

</head>

<body>

<div class="container">

<h1>Employee Management System</h1>

<a href="addEmployee.jsp">Add Employee</a>

<a href="EmployeeServlet?action=list">View Employees</a>

<a href="searchEmployee.jsp">Search Employee</a>

</div>

</body>
</html>