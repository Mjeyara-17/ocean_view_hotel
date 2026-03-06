package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.Connection;

import dao.UserDAO;
import model.User;
import service.UserService;
import util.DBConnection;

@WebServlet(name = "GuestLoginServlet", urlPatterns = { "/GuestLoginServlet" })
public class GuestLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("guestEmail");
        String password = request.getParameter("guestPassword");

        if (email == null || email.trim().isEmpty() ||
                password == null || password.trim().isEmpty()) {
            request.setAttribute("guestError", "Email and Password are required.");
            request.setAttribute("activeTab", "guest");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        try (Connection conn = DBConnection.getDatabaseConnection()) {
            UserDAO userDAO = new UserDAO(conn);
            UserService userService = new UserService(userDAO);

            User guest = userService.login(email, password);

            if (guest != null) {
                HttpSession session = request.getSession();
                session.setAttribute("guestUser", guest);
                session.setAttribute("guestId", guest.getId());
                session.setAttribute("guestName", guest.getFirstName() + " " + guest.getLastName());
                session.setAttribute("guestEmail", guest.getEmail());
                // Also set username for navbar detection
                session.setAttribute("username", guest.getFirstName() + " " + guest.getLastName());
                session.setAttribute("role", "Guest");

                // Redirect to booking or home
                String redirect = (String) session.getAttribute("bookingRedirect");
                if (redirect != null) {
                    session.removeAttribute("bookingRedirect");
                    response.sendRedirect(redirect);
                } else {
                    response.sendRedirect("booking.jsp");
                }
            } else {
                request.setAttribute("guestError", "Invalid email or password.");
                request.setAttribute("activeTab", "guest");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("guestError", "Server error. Please try again.");
            request.setAttribute("activeTab", "guest");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
