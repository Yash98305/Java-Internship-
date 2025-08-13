// Write a program to display the current date time in selected format.
// Format Options - yyyy-MM-dd, MM/dd/yyyy, dd/MM/yyyy, dd-MMM-yyyy


import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

public class Q16 {
    public static void main(String[] args) {
        LocalDate date = LocalDate.now();

        DateTimeFormatter pattern1 = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        System.out.println("dd/MM/yyyy : " + date.format(pattern1));

        DateTimeFormatter pattern2 = DateTimeFormatter.ofPattern("MM/dd/yyyy");
        System.out.println("MM/dd/yyyy : " + date.format(pattern2));

        DateTimeFormatter pattern3 = DateTimeFormatter.ofPattern("yyyy-MM-dd");
        System.out.println("yyyy-MM-dd : " + date.format(pattern3));

        DateTimeFormatter pattern4 = DateTimeFormatter.ofPattern("dd-MMM-yyyy");
        System.out.println("dd-MMM-yyyy : " + date.format(pattern4));
    }
}
