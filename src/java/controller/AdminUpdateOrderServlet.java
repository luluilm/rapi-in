package controller;

import config.Database;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;
@WebServlet("/admin/update-order-status")
public class AdminUpdateOrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        int orderId = Integer.parseInt(req.getParameter("order_id"));
        String status = req.getParameter("status");

        try (Connection conn = Database.getConnection()) {

            // 1️⃣ UPDATE STATUS ORDER
            String updateOrder = "UPDATE orders SET status=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(updateOrder);
            ps.setString(1, status);
            ps.setInt(2, orderId);
            ps.executeUpdate();

            // 2️⃣ AMBIL USER_ID DARI ORDER
            String getUser = "SELECT user_id FROM orders WHERE id=?";
            ps = conn.prepareStatement(getUser);
            ps.setInt(1, orderId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                int userId = rs.getInt("user_id");

                // 3️⃣ INSERT NOTIFIKASI
                String message = "Status order kamu sekarang: " + status;
                String insertNotif = """
                    INSERT INTO notifications (user_id, order_id, message)
                    VALUES (?, ?, ?)
                """;

                ps = conn.prepareStatement(insertNotif);
                ps.setInt(1, userId);
                ps.setInt(2, orderId);
                ps.setString(3, message);
                ps.executeUpdate();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        res.sendRedirect(req.getContextPath() + "/admin/order");
    }
}
