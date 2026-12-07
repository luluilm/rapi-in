package controller;

import config.Database;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/admin/add-user")
public class AddUserServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);

        // 🔐 Cek admin
        if (session == null || !"admin".equals(session.getAttribute("user_role"))) {
            response.sendRedirect("../login.jsp");
            return;
        }

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String role = request.getParameter("role");
        String password = request.getParameter("password");
        String confirm = request.getParameter("confirm_password");

        // Validasi password
        if (!password.equals(confirm)) {
            response.sendRedirect("add-user.jsp?error=password");
            return;
        }

        try (Connection conn = Database.getConnection()) {

            String sql = """
                INSERT INTO users (name, email, password, role, created_at)
                VALUES (?, ?, ?, ?, NOW())
            """;

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password); // (plain OK buat tugas)
            ps.setString(4, role);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // balik ke manage users
        response.sendRedirect("users");
    }
}
