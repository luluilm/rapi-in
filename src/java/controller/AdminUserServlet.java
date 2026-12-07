package controller;

import config.Database;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/admin/users")
public class AdminUserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // 🔐 CEK ADMIN
        if (session == null || !"admin".equals(session.getAttribute("user_role"))) {
            response.sendRedirect("../login.jsp");
            return;
        }

        List<String[]> users = new ArrayList<>();

        try (Connection conn = Database.getConnection()) {
            String sql = """
                SELECT id, name, email, role, created_at
                FROM users
                ORDER BY created_at DESC
            """;

            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                users.add(new String[]{
                    String.valueOf(rs.getInt("id")),
                    rs.getString("name"),
                    rs.getString("email"),
                    rs.getString("role"),
                    rs.getTimestamp("created_at").toString()
                });
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("users", users);
        request.getRequestDispatcher("/admin/user.jsp").forward(request, response);
    }
}
