package studentcloud.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

import studentcloud.app.DBConnection;
import studentcloud.model.Student;

public class StudentDao {

    public List<Student> listStudents(String q, String dept, int limit, int offset, String sortKey, boolean asc) {
        StringBuilder sql = new StringBuilder("SELECT id, name, department, email FROM students WHERE deleted_at IS NULL");
        List<Object> params = new ArrayList<>();

        if (q != null && !q.isBlank()) {
            sql.append(" AND (LOWER(name) LIKE ? OR LOWER(email) LIKE ?)");
            String like = "%" + q.toLowerCase(Locale.ROOT) + "%";
            params.add(like);
            params.add(like);
        }
        if (dept != null && !dept.isBlank()) {
            sql.append(" AND LOWER(department) = ?");
            params.add(dept.toLowerCase(Locale.ROOT));
        }

        String orderBy = "id";
        if ("name".equals(sortKey)) orderBy = "name";
        else if ("department".equals(sortKey)) orderBy = "department";
        else if ("email".equals(sortKey)) orderBy = "email";
        sql.append(" ORDER BY ").append(orderBy).append(asc ? " ASC" : " DESC");
        sql.append(" LIMIT ? OFFSET ?");
        params.add(limit);
        params.add(offset);

        List<Student> students = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {

            for (int i = 0; i < params.size(); i++) {
                Object p = params.get(i);
                if (p instanceof Integer) ps.setInt(i + 1, (Integer) p);
                else ps.setString(i + 1, String.valueOf(p));
            }
            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    students.add(new Student(
                            rs.getInt("id"),
                            rs.getString("name"),
                            rs.getString("department"),
                            rs.getString("email")
                    ));
                }
            }
        } catch (Exception e) {
            throw new IllegalStateException("Failed to list students", e);
        }

        return students;
    }

    public int countStudents(String q, String dept) {
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM students WHERE deleted_at IS NULL");
        List<Object> params = new ArrayList<>();

        if (q != null && !q.isBlank()) {
            sql.append(" AND (LOWER(name) LIKE ? OR LOWER(email) LIKE ?)");
            String like = "%" + q.toLowerCase(Locale.ROOT) + "%";
            params.add(like);
            params.add(like);
        }
        if (dept != null && !dept.isBlank()) {
            sql.append(" AND LOWER(department) = ?");
            params.add(dept.toLowerCase(Locale.ROOT));
        }

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setString(i + 1, String.valueOf(params.get(i)));
            }
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1);
                return 0;
            }
        } catch (Exception e) {
            throw new IllegalStateException("Failed to count students", e);
        }
    }

    public Student getStudentById(int id) {
        String sql = "SELECT id, name, department, email FROM students WHERE id = ? AND deleted_at IS NULL";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                return new Student(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("department"),
                        rs.getString("email")
                );
            }
        } catch (Exception e) {
            throw new IllegalStateException("Failed to load student", e);
        }
    }

    public void updateStudent(Student s) {
        String sql = "UPDATE students SET name = ?, department = ?, email = ? WHERE id = ? AND deleted_at IS NULL";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, s.getName());
            ps.setString(2, s.getDepartment());
            ps.setString(3, s.getEmail());
            ps.setInt(4, s.getId());
            ps.executeUpdate();
        } catch (Exception e) {
            throw new IllegalStateException("Failed to update student", e);
        }
    }

    public void softDeleteStudent(int id, Integer deletedByUserId) {
        String sql = "UPDATE students SET deleted_at = CURRENT_TIMESTAMP, deleted_by = ? WHERE id = ? AND deleted_at IS NULL";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            if (deletedByUserId == null) ps.setNull(1, java.sql.Types.INTEGER);
            else ps.setInt(1, deletedByUserId);
            ps.setInt(2, id);
            ps.executeUpdate();
        } catch (Exception e) {
            throw new IllegalStateException("Failed to soft delete student", e);
        }
    }

    public void restoreStudent(int id) {
        String sql = "UPDATE students SET deleted_at = NULL, deleted_by = NULL WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            throw new IllegalStateException("Failed to restore student", e);
        }
    }

    public int countAllStudents() {
        String sql = "SELECT COUNT(*) FROM students WHERE deleted_at IS NULL";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
            return 0;
        } catch (Exception e) {
            throw new IllegalStateException("Failed to count students", e);
        }
    }

    public Map<String, Integer> countByDepartment() {
        String sql = "SELECT department, COUNT(*) AS cnt FROM students WHERE deleted_at IS NULL GROUP BY department";
        Map<String, Integer> counts = new HashMap<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                String dept = rs.getString("department");
                int cnt = rs.getInt("cnt");
                if (dept == null) continue;
                counts.put(normalizeDept(dept), cnt);
            }
        } catch (Exception e) {
            throw new IllegalStateException("Failed to count by department", e);
        }

        return counts;
    }

    private static String normalizeDept(String dept) {
        return dept.trim().toLowerCase(Locale.ROOT);
    }
}

