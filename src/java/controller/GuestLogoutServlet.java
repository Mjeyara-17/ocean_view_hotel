package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "GuestLogoutServlet", urlPatterns = { "/GuestLogoutServlet" })
public class GuestLogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            // Remove guest-specific attributes
            session.removeAttribute("guestUser");
            session.removeAttribute("guestId");
            session.removeAttribute("guestName");
            session.removeAttribute("guestEmail");
            // If they were only a guest (not staff) also clear username/role
            if (session.getAttribute("loggedInStaff") == null) {
                session.removeAttribute("username");
                session.removeAttribute("role");
                session.invalidate();
            }
        }
        response.sendRedirect("home.jsp");
    }
}
