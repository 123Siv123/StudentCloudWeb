package studentcloud.tools;

import org.mindrot.jbcrypt.BCrypt;

public class HashTool {
    public static void main(String[] args) {
        if (args == null || args.length == 0) {
            System.err.println("Usage: HashTool <password1> [password2...]");
            System.exit(2);
        }
        for (String p : args) {
            String hash = BCrypt.hashpw(p, BCrypt.gensalt(10));
            System.out.println(p + " -> " + hash);
        }
    }
}

