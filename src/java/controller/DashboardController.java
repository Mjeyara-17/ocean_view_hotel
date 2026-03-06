package controller;

import com.google.gson.Gson;
import dao.DashboardDAO;
import java.io.IOException;
import java.sql.Connection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.DashboardStats;
import util.DBConnection;

@WebServlet(name = "DashboardController", urlPatterns = {"/api/dashboard/stats"})
public class DashboardController extends HttpServlet {

    private Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try (Connection conn = DBConnection.getDatabaseConnection()) {
            DashboardDAO dashboardDAO = new DashboardDAO(conn);
            DashboardStats stats = dashboardDAO.getOverviewStats();
            response.getWriter().write(gson.toJson(stats));
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"error\": \"" + e.getMessage() + "\"}");
        }
    }
}
