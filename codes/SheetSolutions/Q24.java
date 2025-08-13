// Write a program to reverse a sentence.
// Input Data: The quick brown fox
// Expected Output: xof nworb kciuq ehT

public class Q24 {
    static String reverseString(String s) {
        int left = 0;
        int right = s.length() - 1;
        char[] carr = s.toCharArray();
        while (right > left) {
            char temp = carr[left];
            carr[left] = carr[right];
            carr[right] = temp;

            left++;
            right--;
        }
        String res = "";
        for (char i : carr) {
            res += i;
        }
        return res;
    }

    public static void main(String[] args) {
        String s = "The quick brown fox";
        System.out.println(reverseString(s));
        ;

    }

}
