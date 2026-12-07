package controller;

import config.Database;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // SESSION GUARD
        if (session == null ||
            session.getAttribute("user_id") == null ||
            !"admin".equals(session.getAttribute("user_role"))) {
            response.sendRedirect("../login.jsp");
            return;
        }

        int totalCustomer = 0;
        int totalOrderToday = 0;
        int totalRevenueToday = 0;

        try (Connection conn = Database.getConnection()) {

            // TOTAL CUSTOMER
            PreparedStatement ps1 = conn.prepareStatement(
                "SELECT COUNT(*) FROM users WHERE role='customer'"
            );
            ResultSet rs1 = ps1.executeQuery();
            if (rs1.next()) totalCustomer = rs1.getInt(1);

            // ORDER HARI INI
            PreparedStatement ps2 = conn.prepareStatement(
                "SELECT COUNT(*) FROM orders WHERE DATE(created_at)=CURDATE()"
            );
            ResultSet rs2 = ps2.executeQuery();
            if (rs2.next()) totalOrderToday = rs2.getInt(1);

            // PENDAPATAN HARI INI
            PreparedStatement ps3 = conn.prepareStatement(
                "SELECT IFNULL(SUM(harga),0) FROM orders WHERE DATE(created_at)=CURDATE()"
            );
            ResultSet rs3 = ps3.executeQuery();
            if (rs3.next()) totalRevenueToday = rs3.getInt(1);

        } catch (Exception e) {
            e.printStackTrace();
        }

        // KIRIM KE JSP
        request.setAttribute("totalCustomer", totalCustomer);
        request.setAttribute("totalOrderToday", totalOrderToday);
        request.setAttribute("totalRevenueToday", totalRevenueToday);

        request.getRequestDispatcher("/admin/dashboard.jsp")
               .forward(request, response);
    }
}
