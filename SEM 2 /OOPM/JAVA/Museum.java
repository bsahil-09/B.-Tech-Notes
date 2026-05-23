import java.util.Scanner;
class MuseumTicket{
    String name;
    int age;
    String ticketId;
    
    public void acceptDetails(){
        Scanner sc = new Scanner(System.in);
        System.out.println("Enter visitor name : ");
        name = sc.nextLine();
        System.out.println("Enter age : " );
        age = sc.nextInt();
        ticketId = "TKT" +(int)(Math.random()* 9000+1000);
    }
    private String getCategory(){
        if(age<12) return "child";
        else if(age>=60) return "Senior Citizen";
        else return "Adult";
    }

    public void displayTicket(){
        System.out.println("--- museum ticket ----");
        System.out.println("Name : " + name);
        System.out.println("Age : " + age);
        System.out.println("TicketId : " + ticketId);
        System.out.println("Category : " + getCategory());

    }
}


public class Museum {
    public static void main(String args[]){
        MuseumTicket mt = new MuseumTicket();
        mt.acceptDetails();
        mt.displayTicket();
    }
    
}
