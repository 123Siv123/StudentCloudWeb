package studentcloud.service;

import java.util.List;
import java.util.Map;

import studentcloud.dao.StudentDao;
import studentcloud.dao.AuditDao;
import studentcloud.model.Student;

public class StudentService {

    private final StudentDao dao;
    private final AuditDao audit;

    public StudentService() {
        this.dao = new StudentDao();
        this.audit = new AuditDao();
    }

    public StudentService(StudentDao dao) {
        this.dao = dao;
        this.audit = new AuditDao();
    }

    public List<Student> listStudents() {
        return dao.listStudents(null, null, 100, 0, "id", true);
    }

    public List<Student> listStudents(String q, String dept, int limit, int offset, String sortKey, boolean asc) {
        return dao.listStudents(q, dept, limit, offset, sortKey, asc);
    }

    public int countStudents(String q, String dept) {
        return dao.countStudents(q, dept);
    }

    public Student getStudentById(int id) {
        return dao.getStudentById(id);
    }

    public void updateStudent(Student s) {
        dao.updateStudent(s);
    }

    public void softDeleteStudent(int id, Integer actorUserId) {
        dao.softDeleteStudent(id, actorUserId);
        audit.log(actorUserId, "STUDENT_SOFT_DELETE", "student", String.valueOf(id), null);
    }

    public void restoreStudent(int id, Integer actorUserId) {
        dao.restoreStudent(id);
        audit.log(actorUserId, "STUDENT_RESTORE", "student", String.valueOf(id), null);
    }

    public int countAllStudents() {
        return dao.countAllStudents();
    }

    public Map<String, Integer> countByDepartment() {
        return dao.countByDepartment();
    }
}

