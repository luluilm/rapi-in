package config;

import java.sql.Connection;
import java.sql.DriverManager;

public class Database {

    // Konfigurasi bisa diatur lewat environment variable (DB_URL, DB_USER, DB_PASS).
    // Default-nya sesuai XAMPP lokal.
    private static final String URL = env("DB_URL",
        "jdbc:mysql://localhost:3306/db_rapiin?useSSL=false&serverTimezone=UTC");
    private static final String USER = env("DB_USER", "root");
    private static final String PASS = env("DB_PASS", "");

    private static String env(String key, String def) {
        String v = System.getenv(key);
        if (v == null || v.isEmpty()) v = System.getProperty(key);
        return (v == null || v.isEmpty()) ? def : v;
    }

    public static Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
