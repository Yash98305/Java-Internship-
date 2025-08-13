// Write a program that accepts an integer (n) and computes the value of n+nn+nnn
// Sample Output:
// Input number: 5
// 5 + 55  + 555 = 615

import java.util.Scanner;

public class Q18 {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int n = sc.nextInt();
        int cal = n + (n + n * 10) + (n + n * 100 + n * 10);
        System.out.println(cal);
    }
}
