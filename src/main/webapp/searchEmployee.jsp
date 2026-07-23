<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"
import="model.Employee"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Employee</title>

<style>

body{
font-family:Arial;
background:#f2f2f2;
}

.container{

width:450px;
margin:auto;
margin-top:50px;
background:white;
padding:25px;
border-radius:10px;
box-shadow:0px 0px 10px gray;

}

input{

width:100%;
padding:10px;
margin:10px 0;

}

input[type=submit]{

background:#007bff;
color:white;
border:none;
cursor:pointer;

}

input[type=submit]:hover{

background:#0056b3;

}

table{

width:100%;
margin-top:20px;
border-collapse:collapse;

}

table,th,td{

border:1px solid black;
padding:8px;
text-align:center;

}

</style>

</head>

<body>

<div class="container">

<h2 align="center">Search Employee</h2>

<form action="EmployeeServlet" method="get">

<input type="hidden" name="action" value="search">

Employee ID

<input type="number" name="id" required>

<input type="submit" value="Search">

</form>

<%

Employee emp=(Employee)request.getAttribute("employee");

if(emp!=null && emp.getId()!=0)
{

%>

<table>

<tr>

<th>ID</th>

<th>Name</th>

<th>Department</th>

<th>Salary</th>

</tr>

<tr>

<td><%=emp.getId()%></td>

<td><%=emp.getName()%></td>

<td><%=emp.getDepartment()%></td>

<td><%=emp.getSalary()%></td>

</tr>

</table>

<%

}

%>

<br>

<a href="index.jsp">Back to Home</a>

</div>

</body>
</html>