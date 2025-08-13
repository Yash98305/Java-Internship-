// Write a program to check if a given sentence has all unique words.

import java.util.HashMap;
import java.util.HashSet;

public class Q22 {
    static boolean uniqueWord(String s) {
        HashSet<Character> h = new HashSet<>();
        for (char i : s.toCharArray()) {
            if (i != ' ' && !h.contains(i)) {
                h.add(i);
            } else if (i == ' ') {
                continue;
            } else {
                return false;
            }
        }
        return true;
    }

    public static void main(String[] args) {
        String s = "Hi the abcd";
        System.out.println(uniqueWord(s));

    }
}
