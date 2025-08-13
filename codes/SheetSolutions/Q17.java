// Write a program to create and display unique three-digit number using 1,2,6,7

public class Q17 {
    static void uniqueThreeDigit(int[] arr) {
        // int c=0;
        for (int i = 0; i < arr.length; i++) {
            for (int j = 0; j < arr.length; j++) {
                for (int k = 0; k < arr.length; k++) {
                    if (i != j && j != k && k != i) {
                        System.out.println(arr[i] + "" + arr[j] + "" + arr[k]);
                        c++;

                    }
                }
            }
        }
        // System.out.println(c);

    }

    public static void main(String[] args) {
        uniqueThreeDigit(new int[] { 1, 2, 6, 7 });
    }
}
