<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"
import="java.util.*,model.Employee"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Employees</title>

<style>

body{
font-family:Arial;
background:#f2f2f2;
}

.container{
width:900px;
margin:auto;
margin-top:40px;
}

table{
width:100%;
border-collapse:collapse;
background:white;
}

th,td{
border:1px solid black;
padding:10px;
text-align:center;
}

th{
background:#007bff;
color:white;
}

a{
text-decoration:none;
padding:5px 10px;
border-radius:5px;
color:white;
}

.edit{
background:green;
}

.delete{
background:red;
}

.home{
background:#007bff;
padding:10px;
display:inline-block;
margin-bottom:20px;
}

</style>

</head>

<body>

<div class="container">

<h2 align="center">Employee List</h2>

<a href="index.jsp" class="home">Home</a>

<table>

<tr>
<th>ID</th>
<th>Name</th>
<th>Department</th>
<th>Salary</th>
<th>Edit</th>
<th>Delete</th>
</tr>

<%

List<Employee> list = (List<Employee>)request.getAttribute("listEmployee");

if(list!=null)
{
    for(Employee emp : list)
    {
%>

<tr>

<td><%=emp.getId()%></td>

<td><%=emp.getName()%></td>

<td><%=emp.getDepartment()%></td>

<td><%=emp.getSalary()%></td>

<td>

<a class="edit"
href="EmployeeServlet?action=edit&id=<%=emp.getId()%>">

Edit

</a>

</td>

<td>

<a class="delete"
href="EmployeeServlet?action=delete&id=<%=emp.getId()%>">

Delete

</a>

</td>

</tr>

<%
    }
}
%>

</table>

</div>

</body>
</html>