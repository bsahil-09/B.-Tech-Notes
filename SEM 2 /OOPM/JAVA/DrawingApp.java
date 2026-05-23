import DrawingTools.CircleTool;
import DrawingTools.RectangleTool;
import java.util.Scanner;

public class DrawingApp {
    public static void main(String args[]) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter radius of circle: ");
        double r = sc.nextDouble();

        CircleTool c = new CircleTool(radius);
        System.out.printf("Circle Area: %.2f%n", c.area());
        System.out.printf("Circle Perimeter: %.2f%n", c.perimeter());

        System.out.print("Enter length and width of rectangle: ");
        double l = sc.nextDouble(), w = sc.nextDouble();

        RectangleTool rect = new RectangleTool(length, width);
        System.out.printf("Rectangle Area: %.2f%n", rect.area());
        System.out.printf("Rectangle Perimeter: %.2f%n", rect.perimeter());
    }
}