package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.Connection;

import dao.StaffDAO;
import dao.UserDAO;
import model.Staff;
import model.User;
import util.DBConnection;

@WebServlet(name = "UnifiedLoginServlet", urlPatterns = { "/UnifiedLoginServlet" })
public class UnifiedLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String identifier = request.getParameter("identifier"); // email or username
        String password = request.getParameter("password");

        if (identifier == null || identifier.trim().isEmpty() ||
                password == null || password.trim().isEmpty()) {
            request.setAttribute("loginError", "Please enter your email/username and password.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        try (Connection conn = DBConnection.getDatabaseConnection()) {

            // --- 1. Try GUEST login (email-based) ---
            if (identifier.contains("@")) {
                UserDAO userDAO = new UserDAO(conn);
                User guest = userDAO.authenticate(identifier.trim(), password);

                if (guest != null) {
                    HttpSession session = request.getSession();
                    session.setAttribute("guestUser", guest);
                    session.setAttribute("guestId", guest.getId());
                    session.setAttribute("guestName", guest.getFirstName() + " " + guest.getLastName());
                    session.setAttribute("guestEmail", guest.getEmail());
                    session.setAttribute("username", guest.getFirstName() + " " + guest.getLastName());
                    session.setAttribute("role", "Guest");

                    String redirect = (String) session.getAttribute("bookingRedirect");
                    if (redirect != null) {
                        session.removeAttribute("bookingRedirect");
                        response.sendRedirect(redirect);
                    } else {
                        response.sendRedirect("home.jsp");
                    }
                    return;
                }
            }

            // --- 2. Try STAFF / ADMIN login (username-based) ---
            StaffDAO staffDAO = new StaffDAO(conn);
            Staff staff = staffDAO.getStaffByUsername(identifier.trim());

            if (staff != null && staff.getPassword().equals(password)) {
                HttpSession session = request.getSession();
                session.setAttribute("loggedInStaff", staff);
                session.setAttribute("staffId", staff.getStaffId());
                session.setAttribute("staffName", staff.getFullName());
                session.setAttribute("roleId", staff.getRoleId());
                session.setAttribute("username", staff.getFullName());
                session.setAttribute("role", staff.getRoleId() == 1 ? "Admin" : "Staff");

                if (staff.getRoleId() == 1) {
                    response.sendRedirect("admin.jsp");
                } else {
                    response.sendRedirect("staff/dashboard.jsp");
                }
                return;
            }

            // --- 3. No match found ---
            request.setAttribute("loginError", "Invalid email/username or password.");
            request.getRequestDispatcher("login.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("loginError", "Server error. Please try again.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
