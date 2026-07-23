<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"
import="model.Employee"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Employee</title>

<style>

body{
font-family:Arial;
background:#f2f2f2;
}

.container{

width:400px;
margin:auto;
margin-top:50px;
background:white;
padding:25px;
box-shadow:0px 0px 10px gray;
border-radius:10px;

}

input{

width:100%;
padding:10px;
margin:10px 0;

}

input[type=submit]{

background:orange;
color:white;
border:none;
cursor:pointer;

}

input[type=submit]:hover{

background:darkorange;

}

</style>

</head>

<body>

<%

Employee emp=(Employee)request.getAttribute("employee");

%>

<div class="container">

<h2>Edit Employee</h2>

<form action="EmployeeServlet" method="get">

<input type="hidden" name="action" value="update">

<input type="hidden" name="id" value="<%=emp.getId()%>">

Employee Name

<input type="text"
name="name"
value="<%=emp.getName()%>"
required>

Department

<input type="text"
name="department"
value="<%=emp.getDepartment()%>"
required>

Salary

<input type="number"
step="0.01"
name="salary"
value="<%=emp.getSalary()%>"
required>

<input type="submit" value="Update Employee">

</form>

<br>

<a href="EmployeeServlet?action=list">Back</a>

</div>

</body>
</html>