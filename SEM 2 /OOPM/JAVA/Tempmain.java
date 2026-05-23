import java.util.Scanner;

class TemperatureOps{
    double CtoF(double c){
        return c*9/5 +32;
    }
    double FtoC(double f){
        return (f-32)*5/9;
    }
    boolean suitableIceCream(double celsius){
        return celsius <=-18;
    }
}

public class Tempmain {
    public static void main(String args[]){
        Scanner sc = new Scanner(System.in);
        TemperatureOps t = new TemperatureOps();
        System.out.print("Enter temp in celsius: ");
        double c = sc.nextDouble();
        System.out.printf("Fahrenheit: %2f%n", t.CtoF(c));
        System.out.print("Enter temp in Fahrenheit: ");
        double f = sc.nextDouble();
        System.out.printf("Celsius: %2f%n", t.FtoC(f));
        System.out.println("suitable for ice cream storage: " + t.suitableIceCream(c));
    }    
}
