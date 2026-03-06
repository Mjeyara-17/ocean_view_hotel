package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import dao.StaffDAO;
import model.Staff;
import service.StaffService;
import util.DBConnection;
import java.sql.Connection;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Validation
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {

            request.setAttribute("error", "Username and Password are required");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        try (Connection conn = DBConnection.getDatabaseConnection()) {

            StaffDAO staffDAO = new StaffDAO(conn);
            StaffService staffService = new StaffService(staffDAO);

            Staff staff = staffService.authenticate(username, password);

            if (staff != null) {

                HttpSession session = request.getSession();
                session.setAttribute("loggedInStaff", staff);
                session.setAttribute("staffId", staff.getStaffId());
                session.setAttribute("staffName", staff.getFullName());
                session.setAttribute("roleId", staff.getRoleId());

                // Role-based redirect
                if (staff.getRoleId() == 1) {
                    response.sendRedirect("admin.jsp");
                } else {
                    response.sendRedirect("staff/dashboard.jsp");
                }

            } else {
                request.setAttribute("error", "Invalid username or password");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Server Error. Please try again.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}