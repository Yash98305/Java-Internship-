// Write a program to count occurrences of words in a given paragraph.

import java.util.HashMap;

public class Q23 {
    public static void main(String[] args) {
        String s = "this is paragraph example. This is very good paragraph";
        String[] sarr = s.split("[\\s\\.]+|\\r?\\n");
        HashMap<String, Integer> h = new HashMap<>();
        for (String i : sarr) {
            h.put(i, h.getOrDefault(i, 0) + 1);
        }
        for (String i : h.keySet()) {
            System.out.println(i + " : " + h.get(i));
        }
    }
}
