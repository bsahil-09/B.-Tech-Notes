import java.util.Scanner;

public class MarksValidation {
    public static void main(String args[]){
        Scanner sc = new Scanner(System.in);
        int[] marks = new int[3];
        System.out.print("Enter marks of 3 subjects (0-100) : ");
        for (int i=0; i<3; i++){
            System.out.print("Subject " + (i+1) +" :");
            marks[i] = sc.nextInt();
        }

        try{
            for (int i=0; i<marks.length; i++){
                if(marks[i]<0 || marks[i]>100)
                    throw new IllegalArgumentException("Invalid mark at subject"+(i+1)+" marks[i]");
            }

            int total  = marks[0] + marks[1]+marks[2];
            double average = total/3.0;
            System.out.print("total marks : " + total + " / 300");
            System.out.print("Average marks : " +average);
        }

        catch(IllegalArgumentException e){
            System.out.println("Exception :" + e.getMessage());
        }
        finally {
        System.out.println("marks processing completed");
        }
    }
    
}
