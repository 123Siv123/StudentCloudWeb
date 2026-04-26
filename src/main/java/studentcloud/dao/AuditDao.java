package studentcloud.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import studentcloud.app.DBConnection;

public class AuditDao {

    public void log(Integer actorUserId, String action, String entityType, String entityId, String detailsJson) {
        String sql = "INSERT INTO audit_log (actor_user_id, action, entity_type, entity_id, details_json) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            if (actorUserId == null) ps.setNull(1, java.sql.Types.INTEGER);
            else ps.setInt(1, actorUserId);
            ps.setString(2, action);
            ps.setString(3, entityType);
            ps.setString(4, entityId);
            ps.setString(5, detailsJson);
            ps.executeUpdate();
        } catch (Exception e) {
            // Audit must not break the main action.
        }
    }
}

