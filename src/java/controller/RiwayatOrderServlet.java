package controller;

import config.Database;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/riwayat")
public class RiwayatOrderServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_id") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("user_id");

        List<String[]> orders = new ArrayList<>();

        try (Connection conn = Database.getConnection()) {
            String sql = """
                SELECT nama_layanan, jenis_layanan, durasi, harga, created_at
                FROM orders
                WHERE user_id = ?
                ORDER BY created_at DESC
            """;

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                orders.add(new String[]{
                    rs.getString("nama_layanan"),
                    rs.getString("jenis_layanan"),
                    rs.getString("durasi"),
                    rs.getString("harga"),
                    rs.getString("created_at")
                });
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("orders", orders);
        request.getRequestDispatcher("riwayat.jsp")
               .forward(request, response);
    }
}



