package studentcloud.dao;

import static org.junit.jupiter.api.Assertions.*;

import java.sql.Connection;
import java.sql.Statement;
import java.util.List;

import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.testcontainers.containers.MySQLContainer;
import org.testcontainers.junit.jupiter.Container;
import org.testcontainers.junit.jupiter.Testcontainers;

import studentcloud.app.DBConnection;
import studentcloud.model.Student;

@Testcontainers
public class StudentDaoIT {

    @Container
    static final MySQLContainer<?> mysql = new MySQLContainer<>("mysql:8.0")
            .withDatabaseName("student_cloud_db")
            .withUsername("test")
            .withPassword("test");

    @BeforeAll
    static void setupSchema() throws Exception {
        System.setProperty("JDBC_URL", mysql.getJdbcUrl() + "&useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC");
        System.setProperty("DB_USER", mysql.getUsername());
        System.setProperty("DB_PASSWORD", mysql.getPassword());

        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement()) {
            st.execute("CREATE TABLE students (id INT PRIMARY KEY, name VARCHAR(100), department VARCHAR(80), email VARCHAR(120), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP NULL, deleted_at TIMESTAMP NULL, deleted_by INT NULL)");
            st.execute("INSERT INTO students (id,name,department,email) VALUES (1,'A','AI','a@example.com')");
        }
    }

    @Test
    void listsStudents() {
        StudentDao dao = new StudentDao();
        List<Student> students = dao.listStudents(null, null, 10, 0, "id", true);
        assertEquals(1, students.size());
        assertEquals(1, students.get(0).getId());
    }

    // DBConnection supports system properties for tests.
}

