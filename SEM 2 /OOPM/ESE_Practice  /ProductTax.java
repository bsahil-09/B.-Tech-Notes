import java.util.Scanner;

interface Taxable{
    double calculateTax();
}

class Product {
    String productName;
    double price;

    void acceptDetails(String name, double price){
        this.productName = name;
        this.price = price;
    }

    void displayDetails(){
        System.out.println("Product Name : "+productName);
        System.out.println("Price : "+price);
    }
}

class ImportedProduct extends Product implements Taxable{
    double customRate;
    double gstRate;

    void acceptTaxDetails(double customs, double gst){
        this.customRate = customs;
        this.gstRate = gst;
    }
    public double calculateTax(){
        return price * (customRate + gstRate)/100;
    }

    double finalPrice(){
        return price + calculateTax();
    }
}

public class ProductTax {
    public static void main(String args[]){
        Scanner sc = new Scanner(System.in);
        ImportedProduct ip = new ImportedProduct();

        System.out.print("Ente product name : ");
        String name = sc.next();
        System.out.print("Enter price : ");
        double price = sc.nextDouble();
        System.out.print("Enter customs rate : ");
        double customs = sc.nextDouble();
        System.out.print("Enter GST rate : ");
        double gst = sc.nextDouble();

        ip.acceptDetails(name,price);
        ip.acceptTaxDetails(customs, gst);

        ip.displayDetails();
        System.out.printf("Customs Rate : %.1f%%%n", customs);
        System.out.printf("GST Rate : %.1f%%%n", gst);
        System.out.printf("Tax Amount : Rs. %.2f%n", ip.calculateTax());
        System.out.printf("Final Price : Rs. %.2f%n", ip.finalPrice());
    }
}
