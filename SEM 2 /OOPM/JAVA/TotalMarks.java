import java.util.Scanner;

public class TotalMarks {
    public static void main(String args[]){
        Scanner sc = new Scanner(System.in);
        System.out.print("enter no of students :");
        int n = sc.nextInt();
        int[] quiz = new int[n], assign = new int[n], total = new int[n];
        System.out.println("enter marks of quiz:");
        for (int i=0; i<n; i++)
            quiz[i] = sc.nextInt();
        System.out.print("enter marks of assignment : ");
        for (int i=0; i<n; i++)
            assign[i] = sc.nextInt();
        System.out.println("Student Totals: ");
        for (int i=0; i<n; i++){
            total[i] = quiz[i] + assign[i];
        System.out.println("Student" + (i+1) + " : " + total[i]);
        }
    }
    
}
