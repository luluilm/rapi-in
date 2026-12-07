package controller;

import config.Database;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/notifications")
public class NotificationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_id") == null) {
            response.getWriter().write("[]");
            return;
        }

        int userId = (int) session.getAttribute("user_id");

        List<String> jsonItems = new ArrayList<>();

        try (Connection conn = Database.getConnection()) {

            String sql = """
                SELECT message, created_at
                FROM notifications
                WHERE user_id = ?
                ORDER BY created_at DESC
            """;

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String message = rs.getString("message")
                        .replace("\"", "\\\""); // 🔥 escape quotes

                String createdAt = rs.getString("created_at");

                jsonItems.add(
                    "{"
                    + "\"message\":\"" + message + "\","
                    + "\"created_at\":\"" + createdAt + "\""
                    + "}"
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.getWriter().write("[" + String.join(",", jsonItems) + "]");
    }
}
