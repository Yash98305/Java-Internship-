import java.util.regex.*;
public class Q30 {
    // Simple, practical regex (case-insensitive)
     static final Pattern EMAIL_PATTERN = Pattern.compile(
        "^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$",
        Pattern.CASE_INSENSITIVE
    );

     static boolean isValidEmail(String email) {
        return email != null && EMAIL_PATTERN.matcher(email).matches();
    }

     public static void main(String[] args) {
        String input = "mydata@abc.com"; 
        System.out.println(isValidEmail(input) ? "It's valid email" : "It's invalid email");
    }
}

