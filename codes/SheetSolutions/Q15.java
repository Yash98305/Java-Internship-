import java.time.LocalDate;
import java.util.Date;
import java.util.Scanner;

public class Q15 {

    public static void main(String[] args) {
        LocalDate currentDate = LocalDate.now();
        System.out.println(currentDate);

        Scanner sc = new Scanner(System.in);

        // Input DOB
        System.out.print("Enter birth year: ");
        int birthYear = sc.nextInt();
        System.out.print("Enter birth month: ");
        int birthMonth = sc.nextInt();
        System.out.print("Enter birth day: ");
        int birthDay = sc.nextInt();

        // Input current date
        System.out.print("Enter current year: ");
        int currentYear = sc.nextInt();
        System.out.print("Enter current month: ");
        int currentMonth = sc.nextInt();
        System.out.print("Enter current day: ");
        int currentDay = sc.nextInt();

        int age = currentYear - birthYear;

        if (currentMonth <= birthMonth && currentDay < birthDay) {
            age--;
        }
        int month = ((12 - birthMonth) + currentMonth) % 12 - 1;
        int day = ((((birthDay == 31) ? 31 : 30) - birthDay) + currentDay) % ((birthDay == 31) ? 31 : 30) + 1;
        System.out.println("Your age is: " + age + " Year, " + month + " Month, " + day + " Days");

        sc.close();
    }
}
