package controller;

import config.Database;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/admin/delete-user")
public class DeleteUserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        // 🔐 Cek session admin
        HttpSession session = request.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("user_role"))) {
            response.sendRedirect("../login.jsp");
            return;
        }

        // Ambil ID user
        int userId = Integer.parseInt(request.getParameter("id"));

        try (Connection conn = Database.getConnection()) {

            // ❗ CUKUP HAPUS USER
            // Orders otomatis kehapus karena ON DELETE CASCADE
            String sql = "DELETE FROM users WHERE id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, userId);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // Kembali ke manage users
        response.sendRedirect("users");
    }
}
