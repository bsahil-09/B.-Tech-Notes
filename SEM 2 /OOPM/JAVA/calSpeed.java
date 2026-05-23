import java.util.Scanner;

public class calSpeed {
    public static void main(String args[]){
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter number of trips :");
        int n = sc.nextInt();
        for (int i=0; i<n; i++){
            System.out.print("Trip" + i + "Enter distance (km): ");
            double dist = sc.nextDouble();
            System.out.print("Trip" + i + "Enter hours (hrs): ");
            double time = sc.nextDouble();

            try {
                if (time ==0 ) throw new ArithmeticException("Time cannot be zero");
                System.out.println("Average speed : " + dist/time);
            }
            catch(ArithmeticException e){
                System.out.println("Error : " + e.getMessage());
            }
        }
    }
    
}
