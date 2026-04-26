package studentcloud.model;

import java.util.Collections;
import java.util.Set;

public class User {
    private final int id;
    private final String username;
    private final String displayName;
    private final boolean active;
    private final Set<String> roles;

    public User(int id, String username, String displayName, boolean active, Set<String> roles) {
        this.id = id;
        this.username = username;
        this.displayName = displayName;
        this.active = active;
        this.roles = roles == null ? Collections.emptySet() : Collections.unmodifiableSet(roles);
    }

    public int getId() {
        return id;
    }

    public String getUsername() {
        return username;
    }

    public String getDisplayName() {
        return displayName;
    }

    public boolean isActive() {
        return active;
    }

    public Set<String> getRoles() {
        return roles;
    }

    public boolean hasRole(String role) {
        return roles.contains(role);
    }
}

