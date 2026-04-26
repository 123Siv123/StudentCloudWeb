package studentcloud.service;

import java.util.Set;

import org.mindrot.jbcrypt.BCrypt;
import studentcloud.dao.UserDao;
import studentcloud.model.User;

public class AuthService {

    private final UserDao userDao;

    public AuthService() {
        this.userDao = new UserDao();
    }

    public AuthService(UserDao userDao) {
        this.userDao = userDao;
    }

    public User authenticate(String username, String password) {
        if (username == null || username.isBlank() || password == null) return null;

        UserDao.DbUserRecord rec = userDao.findByUsername(username);
        if (rec == null) {
            // Demo fallback: supports local/docker without needing seeded BCrypt hashes.
            // If DB users exist, they take precedence.
            return authenticateEnvAdmin(username, password);
        }
        if (rec.user == null || !rec.user.isActive()) return null;

        String hash = rec.passwordHash;
        if (hash == null || hash.isBlank()) return null;

        boolean ok;
        try {
            ok = BCrypt.checkpw(password, hash);
        } catch (Exception e) {
            // If DB hash is invalid/missing, allow demo env admin fallback.
            return authenticateEnvAdmin(username, password);
        }
        if (ok) return rec.user;

        // Wrong password in DB → still allow env admin login for demos.
        return authenticateEnvAdmin(username, password);
    }

    private static User authenticateEnvAdmin(String username, String password) {
        String expectedUser = envOrNull("ADMIN_USERNAME");
        String expectedPass = envOrNull("ADMIN_PASSWORD");
        if (expectedUser == null || expectedPass == null) return null;
        if (!expectedUser.equals(username) || !expectedPass.equals(password)) return null;
        return new User(0, username, "Admin", true, Set.of("ADMIN"));
    }

    private static String envOrNull(String key) {
        try {
            String v = System.getenv(key);
            return (v == null || v.isBlank()) ? null : v;
        } catch (SecurityException e) {
            return null;
        }
    }
}

