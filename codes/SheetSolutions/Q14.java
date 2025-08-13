// Write a program to convert a specified number of days into years, weeks and days.
// i.e. 365 -> 1 Year, 370 -> 1 year 5 days or 385 -> 1 Year, 2 Weeks, 6 Days

public class Q14 {
    static void convert(int n) {
        int year = n / 356;
        int week = (n % 365) / 7;
        int day = ((n % 365) % 7) / 1;
        if (year == 0 && week == 0 && day > 0) {
            System.out.println(day + " Days");
        } else if (year == 0 && day == 0 && week > 0) {
            System.out.println(week + " Week");
        } else if (year > 0 && day == 0 && week == 0) {
            System.out.println(year + " Year");
        } else if (year == 0 && day > 0 && week > 0) {
            System.out.println(week + " Week, " + day + " Days");
        } else if (year > 0 && day == 0 && week > 0) {
            System.out.println(year + " Year, " + week + " Week");
        } else if (year > 0 && day > 0 && week == 0) {
            System.out.println(year + " Year, " + day + " Days");
        } else {
            System.out.println(year + " Year, " + week + " Week, " + day + " Days");
        }
    }

    public static void main(String[] args) {
        int n1 = 365;
        int n2 = 370;
        int n3 = 385;
        convert(n1);
        convert(n2);
        convert(n3);

    }

}
