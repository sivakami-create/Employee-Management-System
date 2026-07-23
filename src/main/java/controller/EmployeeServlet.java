package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.RequestDispatcher;

import model.Employee;
import model.EmployeeDAO;

@WebServlet("/EmployeeServlet")
public class EmployeeServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    EmployeeDAO dao = new EmployeeDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            action = "list";
        }

        try {

            switch (action) {

            case "new":
                response.sendRedirect("addEmployee.jsp");
                break;

            case "insert":

                String name = request.getParameter("name");
                String department = request.getParameter("department");
                double salary = Double.parseDouble(request.getParameter("salary"));

                Employee emp = new Employee();
                emp.setName(name);
                emp.setDepartment(department);
                emp.setSalary(salary);

                dao.insertEmployee(emp);

                response.sendRedirect("EmployeeServlet?action=list");

                break;

            case "delete":

                int id = Integer.parseInt(request.getParameter("id"));

                dao.deleteEmployee(id);

                response.sendRedirect("EmployeeServlet?action=list");

                break;

            case "edit":

                int editId = Integer.parseInt(request.getParameter("id"));

                Employee employee = dao.selectEmployee(editId);

                request.setAttribute("employee", employee);

                RequestDispatcher dispatcher = request.getRequestDispatcher("editEmployee.jsp");

                dispatcher.forward(request, response);

                break;

            case "update":

                int updateId = Integer.parseInt(request.getParameter("id"));

                String updateName = request.getParameter("name");
                String updateDepartment = request.getParameter("department");
                double updateSalary = Double.parseDouble(request.getParameter("salary"));

                Employee updateEmp = new Employee(updateId, updateName, updateDepartment, updateSalary);

                dao.updateEmployee(updateEmp);

                response.sendRedirect("EmployeeServlet?action=list");

                break;

            case "search":

                int searchId = Integer.parseInt(request.getParameter("id"));

                Employee searchEmp = dao.selectEmployee(searchId);

                request.setAttribute("employee", searchEmp);

                RequestDispatcher rd = request.getRequestDispatcher("searchEmployee.jsp");

                rd.forward(request, response);

                break;

            default:

                List<Employee> list = dao.selectAllEmployees();

                request.setAttribute("listEmployee", list);

                RequestDispatcher dispatcher2 = request.getRequestDispatcher("viewEmployee.jsp");

                dispatcher2.forward(request, response);

                break;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);

    }

}