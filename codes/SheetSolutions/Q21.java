// Write a program to count and display frequency of letters and digits from the String given by the user as a command-line argument.
public class Q21 {
    public static void main(String[] args) {
        if (args.length == 0) {
            System.out.println("Please provide a string as a command-line argument.");
            return;
        }

        String input = args[0];
        int[] letterFreq = new int[26]; // A-Z
        int[] digitFreq = new int[10];  // 0-9

        // Count frequencies
        for (char ch : input.toCharArray()) {
            if (Character.isLetter(ch)) {
                ch = Character.toLowerCase(ch);
                letterFreq[ch - 'a']++;
            } else if (Character.isDigit(ch)) {
                digitFreq[ch - '0']++;
            }
        }

        // Display letter frequencies
        System.out.println("Letter Frequencies:");
        for (int i = 0; i < 26; i++) {
            if (letterFreq[i] > 0) {
                System.out.println((char) (i + 'a') + " : " + letterFreq[i]);
            }
        }

        // Display digit frequencies
        System.out.println("\nDigit Frequencies:");
        for (int i = 0; i < 10; i++) {
            if (digitFreq[i] > 0) {
                System.out.println(i + " : " + digitFreq[i]);
            }
        }

    }
}
