import java.util.Scanner;

public class CmdArgument {
    public static void main(String args[]){
        if (args.length != 8) {
            System.out.println("Please provide exactly 8 integers. ");
            return;
        }
        int count = 0;
        System.out.println("Numbers gerater than 50 :");
        for (String s : args) {
            int num = Integer.parseInt(s);
            if(num>50){
                System.out.println(num);
                count++;
            }
            
        }
        System.out.println("count: "+ count);
    }

    
}
