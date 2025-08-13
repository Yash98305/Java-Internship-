// Write a program to check whether two given strings are anagram or not. Two strings are said to be anagram if they contain the same set of characters but in different order. For example, “Mother In Law” and “Hitler Woman” are anagrams

public class Q28 {
    static boolean anagram(int[] s, int[] cs) {
        for (int i = 0; i < 26; i++) {
            if (s[i] != cs[i]) {
                return false;
            }
        }
        return true;
    }

    public static void main(String[] args) {
        String s = "Mother In Law";
        String s2 = "Hitler Woman";
        s = s.toLowerCase();
        s2 = s2.toLowerCase();
        int arr[] = new int[26];
        int carr[] = new int[26];

        for (char i : s.toCharArray()) {
            if (i != ' ')
                arr[(int) i - 97]++;
        }
        for (char i : s2.toCharArray()) {
            if (i != ' ')
                carr[(int) i - 97]++;
        }
        System.out.println(anagram(arr, carr));
    }
}
