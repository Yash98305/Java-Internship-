// Write a program that will make all vowels uppercase and consonant lowercase for a given string.

public class Q20 {
    public static void main(String[] args) {
        String s = "anjjJeEndfAAJJjkdjAJKnnNKdkfkgp";
        for (int i = 0; i < s.length(); i++) {
            if (s.charAt(i) == 'a' || s.charAt(i) == 'A' || s.charAt(i) == 'e' || s.charAt(i) == 'E'
                    || s.charAt(i) == 'i' || s.charAt(i) == 'I' || s.charAt(i) == 'o' || s.charAt(i) == 'O'
                    || s.charAt(i) == 'u' || s.charAt(i) == 'U') {
                System.out.print(Character.toUpperCase(s.charAt(i)));
            } else {
                System.out.print(Character.toLowerCase(s.charAt(i)));
            }

        }
    }

}
