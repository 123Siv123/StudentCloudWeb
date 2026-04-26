package studentcloud.app;

import java.sql.Connection;
import java.sql.DriverManager;
import java.util.Objects;

public class DBConnection {

    private static final String DEFAULT_DB_HOST = "localhost";
    private static final String DEFAULT_DB_PORT = "3306";
    private static final String DEFAULT_DB_NAME = "student_cloud_db";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (Exception e) {
            throw new IllegalStateException("MySQL JDBC driver not found", e);
        }
    }

    public static Connection getConnection() {
        String jdbcUrl = envOrNull("JDBC_URL");
        if (jdbcUrl == null || jdbcUrl.isBlank()) {
            String host = envOrDefault("DB_HOST", DEFAULT_DB_HOST);
            String port = envOrDefault("DB_PORT", DEFAULT_DB_PORT);
            String dbName = envOrDefault("DB_NAME", DEFAULT_DB_NAME);
            jdbcUrl = "jdbc:mysql://" + host + ":" + port + "/" + dbName
                + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
        }

        String user = envOrNull("DB_USER");
        String password = envOrNull("DB_PASSWORD");

        if (user == null || user.isBlank()) {
            throw new IllegalStateException("DB_USER is not set");
        }
        Objects.requireNonNull(password, "DB_PASSWORD is not set");

        try {
            return DriverManager.getConnection(jdbcUrl, user, password);
        } catch (Exception e) {
            throw new IllegalStateException("Failed to connect to database using JDBC_URL/DB_* environment variables", e);
        }
    }

    private static String envOrDefault(String key, String defaultValue) {
        String v = envOrNull(key);
        return (v == null || v.isBlank()) ? defaultValue : v;
    }

    private static String envOrNull(String key) {
        try {
            String prop = System.getProperty(key);
            if (prop != null && !prop.isBlank()) {
                return prop;
            }
            return System.getenv(key);
        } catch (SecurityException e) {
            return null;
        }
    }
}
