class Member{
    protected int memberId;
    public String name;
    private double walletBalance;
    public void setData(int id, String n, double balance){
        memberId = id;
        name = n;
        walletBalance = balance;
    }

    public void displayData(){
        System.out.println("Member ID:" + memberId);
        System.out.println("Name :" + name);
        System.out.println("WalletBalance :" + walletBalance);
    }
}

public class MemberTest {
    public static void main(String args[]){
        Member m = new Member();
        m.setData(101, "Alice", 2500.90);
        m.displayData();

    }
    
}
