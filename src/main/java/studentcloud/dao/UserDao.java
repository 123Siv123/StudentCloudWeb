package studentcloud.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLSyntaxErrorException;
import java.util.HashSet;
import java.util.Set;

import studentcloud.app.DBConnection;
import studentcloud.model.User;

public class UserDao {

    public DbUserRecord findByUsername(String username) {
        String userSql = "SELECT id, username, password_hash, display_name, is_active FROM users WHERE username = ?";
        String rolesSql = "SELECT role FROM user_roles WHERE user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(userSql)) {

            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;

                int id = rs.getInt("id");
                String uname = rs.getString("username");
                String hash = rs.getString("password_hash");
                String display = rs.getString("display_name");
                boolean active = rs.getBoolean("is_active");

                Set<String> roles = new HashSet<>();
                try (PreparedStatement prs = con.prepareStatement(rolesSql)) {
                    prs.setInt(1, id);
                    try (ResultSet rrs = prs.executeQuery()) {
                        while (rrs.next()) roles.add(rrs.getString("role"));
                    }
                }

                User user = new User(id, uname, display, active, roles);
                return new DbUserRecord(user, hash);
            }
        } catch (SQLSyntaxErrorException e) {
            // Backward-compatible: older DB volumes may not have the auth tables yet.
            // Returning null lets AuthService fall back to env-based demo login.
            String msg = e.getMessage();
            if (msg != null && msg.toLowerCase().contains("doesn't exist")) {
                return null;
            }
            throw new IllegalStateException("Failed to load user by username", e);
        } catch (Exception e) {
            throw new IllegalStateException("Failed to load user by username", e);
        }
    }

    public static final class DbUserRecord {
        public final User user;
        public final String passwordHash;

        public DbUserRecord(User user, String passwordHash) {
            this.user = user;
            this.passwordHash = passwordHash;
        }
    }
}

