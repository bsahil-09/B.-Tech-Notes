import java.util.Scanner;

public class CityArray {
    public static void main(String args[]){
        String[] cities = {"Mumbai", "Delhi","Chennai","NewJersey","London"};
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter index (0-4) : ");

        try{
            int idx = sc.nextInt();
            System.out.println("City :" + cities[idx]);
        }
        catch (ArrayIndexOutOfBoundsException e) {
            System.out.println("Invalid index! Please enter between 0 and 4");
        }
    }
    
}
