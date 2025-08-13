// Write a program to partition an given array of integers into even numbers first and odd numbers second. int [] nums = {7, 2, 4, 1, 3, 5, 6, 8, 2, 10};
// Expected Output: {10, 2, 4, 2, 8, 6, 5, 3, 1, 7}	
class Q12 {
    public static void main(String[] args) {
        int arr[] = { 7, 2, 4, 1, 3, 5, 6, 8, 2, 10 };
        int left = 0;
        int right = arr.length - 1;
        while (right >= left) {
            // even
            if ((arr[left] & 1) == 0) {
                left++;
                continue;
            }
            // odd
            if ((arr[right] & 1) == 1) {
                right--;
                continue;
            }
            // swap
            if ((arr[left] & 1) == 1 && (arr[right] & 1) == 0) {
                int temp = arr[left];
                arr[left] = arr[right];
                arr[right] = temp;
            }
        }
        for (int i : arr) {
            System.out.print(i + " ");
        }
    }
}