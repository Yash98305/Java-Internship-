// Write a program to count the letters, spaces, numbers and other characters of an input string.
// Expected Output
// The string is :  Aa kiu, I swd skieo 236587. GH kiu: sieo?? 25.33
// letter: 23
// space: 9
// number: 10
// other: 6

public class Q25 {
    public static void main(String[] args) {
        String s = "Aa kiu, I swd skieo 236587. GH kiu: sieo?? 25.33";
        System.out.println((char) 122);
        int letter = 0;
        int digit = 0;
        int space = 0;
        int other = 0;
        for (char i : s.toCharArray()) {
            if ((i >= (char) 65 && i <= (char) 90) || (i >= (char) 97 && i <= (char) 122)) {
                letter++;
            } else if (i >= '0' && i <= '9') {
                digit++;
            } else if (i == ' ') {
                space++;
            } else {
                other++;
            }
        }
        System.out.println("letter : " + letter);
        System.out.println("space : " + space);
        System.out.println("number : " + digit);
        System.out.println("other : " + other);
    }
}
