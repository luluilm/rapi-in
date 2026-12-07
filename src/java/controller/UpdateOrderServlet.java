package controller;

import config.Database;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/admin/update-order")
public class UpdateOrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int orderId = Integer.parseInt(request.getParameter("order_id"));
        String status = request.getParameter("status");

        try (Connection conn = Database.getConnection()) {

            // 1️⃣ UPDATE STATUS ORDER
            String updateOrder = "UPDATE orders SET status=? WHERE id=?";
            PreparedStatement ps1 = conn.prepareStatement(updateOrder);
            ps1.setString(1, status);
            ps1.setInt(2, orderId);
            ps1.executeUpdate();

            // 2️⃣ AMBIL USER_ID DARI ORDER
            int userId = 0;
            String getUser = "SELECT user_id FROM orders WHERE id=?";
            PreparedStatement ps2 = conn.prepareStatement(getUser);
            ps2.setInt(1, orderId);
            ResultSet rs = ps2.executeQuery();
            if (rs.next()) {
                userId = rs.getInt("user_id");
            }

            // 3️⃣ PESAN NOTIFIKASI FINAL (SESUSAI RULE)
            String message;
            switch (status) {
                case "(1) on_progress":
                    message = "🚚 Cleaner berangkat!";
                    break;
                case "(2) diproses":
                    message = "🧹 Cleaning diproses!";
                    break;
                case "(3) selesai":
                    message = "✅ Cleaning selesai!";
                    break;
                default:
                    message = "📦 Status pesanan diperbarui";
            }

            // 4️⃣ INSERT KE NOTIFICATIONS
            String insertNotif = """
                INSERT INTO notifications (user_id, order_id, message, is_read, created_at)
                VALUES (?, ?, ?, 0, NOW())
            """;

            PreparedStatement ps3 = conn.prepareStatement(insertNotif);
            ps3.setInt(1, userId);
            ps3.setInt(2, orderId);
            ps3.setString(3, message);
            ps3.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // 5️⃣ BALIK KE MANAGE ORDER
        response.sendRedirect(request.getContextPath() + "/admin/order");
    }
}
