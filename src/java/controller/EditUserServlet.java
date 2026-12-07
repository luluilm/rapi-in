package controller;

import config.Database;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import model.Admin;
import model.Customer;
import model.User;

@WebServlet("/admin/edit-user")
public class EditUserServlet extends HttpServlet {

    // TAMPILKAN FORM EDIT
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // 🔐 CEK ADMIN
        if (session == null || !"admin".equals(session.getAttribute("user_role"))) {
            response.sendRedirect("../login.jsp");
            return;
        }

        int id = Integer.parseInt(request.getParameter("id"));

        try (Connection conn = Database.getConnection()) {

            String sql = "SELECT id, name, email, role FROM users WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                User user;

                String role = rs.getString("role");

                if ("admin".equals(role)) {
                    user = new Admin(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("email")
                    );
                } else {
                    user = new Customer(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("email")
                    );
                }

                request.setAttribute("user", user);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.getRequestDispatcher("/admin/edit-user.jsp")
               .forward(request, response);
    }

    // SIMPAN PERUBAHAN
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || !"admin".equals(session.getAttribute("user_role"))) {
            response.sendRedirect("../login.jsp");
            return;
        }

        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");

        try (Connection conn = Database.getConnection()) {

            String sql = "UPDATE users SET name=? WHERE id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, name);
            ps.setInt(2, id);
            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        // BALIK KE MANAGE USERS
        response.sendRedirect(request.getContextPath() + "/admin/users");
    }
}
