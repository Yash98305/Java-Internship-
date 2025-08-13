// Use given digits in input to make the greatest and smallest numbers.

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Scanner;

public class Q19 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.println("Enter a digit");
        int n = sc.nextInt();

        ArrayList<Integer> arr = new ArrayList<>();
        while (n != 0) {
            arr.add(n % 10);
            n = n / 10;
        }
        Collections.sort(arr);
        System.out.print("smallest number : ");
        for (int i = 0; i < arr.size(); i++) {
            System.out.print(arr.get(i));
        }
        System.out.println();
        System.out.print("greatest number : ");
        for (int i = arr.size() - 1; i >= 0; i--) {
            System.out.print(arr.get(i));
        }
        System.out.println();
    }
}
