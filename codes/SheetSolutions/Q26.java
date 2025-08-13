// Write a program to extract digits and alphabets from the given string and sort them in ascending order.

import java.util.ArrayList;
import java.util.Collections;

public class Q26 {
    public static void main(String[] args) {
        String s = "hello yash 112 4384";
        ArrayList<Character> carr = new ArrayList<>();
        ArrayList<Character> iarr = new ArrayList<>();
        for (char i : s.toCharArray()) {
            if ((i >= (char) 65 && i <= (char) 90) || (i >= (char) 97 && i <= (char) 122)) {
                carr.add(i);
            } else if (i >= '0' && i <= '9') {
                iarr.add(i);
            }
        }
        Collections.sort(carr);
        Collections.sort(iarr);
        System.out.println("letter : " + carr);
        System.out.println("number : " + iarr);
    }
}
