// Write a program to show the amount in words upto 4 digits. If it’s more than 4 digits show an error message and vice versa.
// Input Data:  234
// Expected Output: Two hundred thirty four only
// Input Data:  Two thousand thirty four only
// Expected Output: 2034

public class Q29 {
    public static void main(String[] args) {
        int t = 1441;
        char[] arr = (t + "").toCharArray();
        String s = "";
        String[] one = { "", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "" };
        String[] tens = { "", "", "twenty", "thirty", "fourty", "fifty", "sixty", "seventy", "eighty", "ninety" };
        String[] twenty = { "ten", "eleven", "twelve", "thirteen", "fourteen", "fifteen", "sixteen", "seventeen",
                "eighteen", "nineteen" };
        for (int i = 0; i < arr.length; i++) {
            if(arr.length>4){
System.out.println("you only use up to four digit no. only");
break;
            }
            else if (arr.length == 4) {
                if (i == 0) {
                    s += one[arr[i] - 48] + " thousand ";
                } else if (i == 1 && arr[i] != '0') {
                    s += one[arr[i] - 48] + " hundred ";
                } else if (i == 2 && arr[i] - 48 > 1 && arr[i + 1] != '0') {
                    s += tens[arr[i] - 48] + " " + one[arr[i + 1] - 48] + " ";
                    break;
                } else if (i == 2 && arr[i] - 48 > 1) {
                    s += tens[arr[i] - 48] + " ";
                    break;
                } else if (i == 2 && arr[i] == '0' && arr[i + 1] != '0') {
                    s += one[arr[i + 1] - 48] + " ";
                } else if (i == 2 && arr[i] == '1') {
                    s += twenty[arr[i + 1] - 48] + " ";
                }
            } else if (arr.length == 3) {
                if (i == 0 && arr[i] != '0') {
                    s += one[arr[i] - 48] + " hundred ";
                } else if (i == 1 && arr[i] - 48 > 1 && arr[i + 1] != '0') {
                    s += tens[arr[i] - 48] + " " + one[arr[i + 1] - 48] + " ";
                    break;
                } else if (i == 1 && arr[i] - 48 > 1) {
                    s += tens[arr[i] - 48] + " ";
                    break;
                } else if (i == 1 && arr[i] == '0' && arr[i + 1] != '0') {
                    s += one[arr[i + 1] - 48] + " ";
                } else if (i == 1 && arr[i] == '1') {
                    s += twenty[arr[i + 1] - 48] + " ";
                }

            }else if (arr.length == 2) {
                if (i == 0 && arr[i] - 48 > 1 && arr[i + 1] != '0') {
                    s += tens[arr[i] - 48] + " " + one[arr[i + 1] - 48] + " ";
                    break;
                } else if (i == 0 && arr[i] - 48 > 1) {
                    s += tens[arr[i] - 48] + " ";
                    break;
                } else if (i == 0 && arr[i] == '0' && arr[i + 1] != '0') {
                    s += one[arr[i + 1] - 48] + " ";
                } else if (i == 0 && arr[i] == '1') {
                    s += twenty[arr[i + 1] - 48] + " ";
                }

            }
            else {
                    s += one[arr[i] - 48] + " ";
                    break;
                }

            }
            
System.out.println(s+"only.");

    }
}