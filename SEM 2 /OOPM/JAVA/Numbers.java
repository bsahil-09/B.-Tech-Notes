import java.util.Scanner;

public class Numbers {
    public static void main(String args[]){
        Scanner sc = new Scanner(System.in);
        System.out.print("Enter N ");
        int n = sc.nextInt();
        int count = 0;
        System.out.println("Numbers divisble by both 3 & 5 :");
        for (int i=0; i<n; i++){
            int num = sc.nextInt();
            if ((num %3 ==0) && (num%5==0)){
                System.out.println(num);
                count++;
            }
        }
        System.out.println("Count : " + count);
    }
    
}
