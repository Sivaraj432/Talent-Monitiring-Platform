package db;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class GeneratePayslipServlet
 */
@WebServlet("/GeneratePayslipServlet")
public class GeneratePayslipServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public GeneratePayslipServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		String name = request.getParameter("empName");
        String dept = request.getParameter("department");
        String month = request.getParameter("month");

        double basic = parseDouble(request.getParameter("basicSalary"));
        double hra = parseDouble(request.getParameter("hra"));
        double allowance = parseDouble(request.getParameter("allowance"));
        double deduction = parseDouble(request.getParameter("deduction"));

        Connection con = null;
        PreparedStatement ps = null;

        try {

            Class.forName("com.mysql.jdbc.Driver");

            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/employee_db?useSSL=false&serverTimezone=UTC",
                    "root",
                    "root");

            String sql =
                "INSERT INTO payslip " +
                "(emp_name, department, month, basic_salary, hra, allowance, deduction) " +
                "VALUES (?,?,?,?,?,?,?)";

            ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, dept);
            ps.setString(3, month);
            ps.setDouble(4, basic);
            ps.setDouble(5, hra);
            ps.setDouble(6, allowance);
            ps.setDouble(7, deduction);

            ps.executeUpdate();

            response.sendRedirect("generatePayslip.jsp?success=1");

        } catch (Exception e) {

            e.printStackTrace();
            response.getWriter().println("Database Error: " + e.getMessage());

        } finally {

            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception ignored) {}
        }
    }

    private double parseDouble(String value) {
        if (value == null || value.trim().isEmpty())
            return 0.0;
        return Double.parseDouble(value.trim());
    }

	
		

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
