package studentcloud.service;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Pattern;

public class StudentValidator {

    private static final Pattern EMAIL = Pattern.compile("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$");

    public List<String> validate(String name, String department, String email) {
        List<String> errors = new ArrayList<>();

        if (name == null || name.isBlank() || name.length() > 100) {
            errors.add("Name must be 1-100 characters");
        }
        if (department == null || department.isBlank() || department.length() > 80) {
            errors.add("Department must be 1-80 characters");
        }
        if (email == null || email.isBlank() || email.length() > 120 || !EMAIL.matcher(email).matches()) {
            errors.add("Email must be a valid address");
        }
        return errors;
    }
}

