package model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EmployeeDAO {

    private String jdbcURL = "jdbc:mysql://localhost:3306/employeedb";
    private String jdbcUsername = "root";
    private String jdbcPassword = "root123";   // Change this if your MySQL password is different

    private static final String DRIVER = "com.mysql.cj.jdbc.Driver";

    protected Connection getConnection() {

        Connection con = null;

        try {

            Class.forName(DRIVER);

            con = DriverManager.getConnection(
                    jdbcURL,
                    jdbcUsername,
                    jdbcPassword);

            System.out.println("Database Connected Successfully...");

        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }

    // INSERT

    public void insertEmployee(Employee emp) {

        String sql = "INSERT INTO employee(name, department, salary) VALUES(?,?,?)";

        try {

            Connection con = getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, emp.getName());
            ps.setString(2, emp.getDepartment());
            ps.setDouble(3, emp.getSalary());

            ps.executeUpdate();

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // UPDATE

    public void updateEmployee(Employee emp) {

        String sql = "UPDATE employee SET name=?, department=?, salary=? WHERE id=?";

        try {

            Connection con = getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, emp.getName());
            ps.setString(2, emp.getDepartment());
            ps.setDouble(3, emp.getSalary());
            ps.setInt(4, emp.getId());

            ps.executeUpdate();

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // DELETE

    public void deleteEmployee(int id) {

        String sql = "DELETE FROM employee WHERE id=?";

        try {

            Connection con = getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            ps.executeUpdate();

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // SEARCH BY ID

    public Employee selectEmployee(int id) {

        Employee emp = new Employee();

        String sql = "SELECT * FROM employee WHERE id=?";

        try {

            Connection con = getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                emp.setId(rs.getInt("id"));
                emp.setName(rs.getString("name"));
                emp.setDepartment(rs.getString("department"));
                emp.setSalary(rs.getDouble("salary"));

            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return emp;
    }

    // VIEW ALL

    public List<Employee> selectAllEmployees() {

        List<Employee> list = new ArrayList<Employee>();

        String sql = "SELECT * FROM employee";

        try {

            Connection con = getConnection();

            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Employee emp = new Employee();

                emp.setId(rs.getInt("id"));
                emp.setName(rs.getString("name"));
                emp.setDepartment(rs.getString("department"));
                emp.setSalary(rs.getDouble("salary"));

                list.add(emp);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

}