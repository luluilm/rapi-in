package controller.admin;

import config.Database;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/admin/order")
public class AdminOrderServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<String[]> orders = new ArrayList<>();

        try (Connection conn = Database.getConnection()) {

            // 🔥 FILTER ORDER HARI INI
            String sql = """
                SELECT 
                    o.id,
                    u.name AS user_name,
                    o.nama_layanan,
                    o.jenis_layanan,
                    o.status
                FROM orders o
                JOIN users u ON o.user_id = u.id
                WHERE DATE(o.created_at) = CURDATE()
                ORDER BY o.created_at DESC
            """;

            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                orders.add(new String[]{
                    rs.getString("id"),             // 0
                    rs.getString("user_name"),      // 1
                    rs.getString("nama_layanan"),   // 2
                    rs.getString("jenis_layanan"),  // 3
                    rs.getString("status")          // 4
                });
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("orders", orders);
        request.getRequestDispatcher("/admin/order.jsp")
               .forward(request, response);
    }
}
