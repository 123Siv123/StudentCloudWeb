package studentcloud.service;

import static org.junit.jupiter.api.Assertions.*;

import java.util.List;

import org.junit.jupiter.api.Test;

public class StudentValidatorTest {

    @Test
    void validatesHappyPath() {
        StudentValidator v = new StudentValidator();
        List<String> errors = v.validate("Alice", "AI", "alice@example.com");
        assertTrue(errors.isEmpty());
    }

    @Test
    void rejectsBadEmail() {
        StudentValidator v = new StudentValidator();
        List<String> errors = v.validate("Alice", "AI", "not-an-email");
        assertFalse(errors.isEmpty());
    }
}

