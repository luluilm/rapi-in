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
import model.User;
import model.Admin;
import model.Customer;


@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try (Connection conn = Database.getConnection()) {

            String sql = "SELECT id, name, email, role FROM users WHERE email = ? AND password = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                HttpSession session = request.getSession();
                session.setAttribute("user_id", rs.getInt("id"));
                session.setAttribute("user_name", rs.getString("name"));
                session.setAttribute("user_email", rs.getString("email"));

                String role = rs.getString("role");
                session.setAttribute("user_role", role);
                
                // ===== OOP OBJECT (TAMBAHAN AMAN) =====
                User user;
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
                session.setAttribute("user_object", user);
                // =====================================

                // 🔥 REDIRECT SESUAI ROLE
                if ("admin".equals(role)) {
                    response.sendRedirect("admin/dashboard");
                } else {
                    response.sendRedirect("dashboard.jsp");
                }

            } else {
                request.setAttribute("error", "Email atau password salah!");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Terjadi kesalahan sistem!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
