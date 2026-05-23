class TablePrinter implements Runnable{
    int number, start, end;

    TablePrinter(int number, int start, int end){
        this.number = number;
        this.start = start;
        this.end = end;
    }

    public void run(){
        String name = Thread.currentThread().getName();
        for (int i = start; i<=end; i++){
            System.out.println("[" + name + "] " + number + " x " + i + " = " + (number * i));
            try{
                Thread.sleep(1000);
            }
            catch (InterruptedException e){
                System.out.println("[" + number + "] Interrupted." );
                return;
            }
        }
    }
}

public class Q1TablePrinter {
    public static void main(String args[]) throws InterruptedException{
        Thread t1 = new Thread(new TablePrinter(5, 1, 10), "Table-5");
        Thread t2 = new Thread(new TablePrinter(7, 1, 10), "Table-5");

        t1.start();
        t2.start();

        t1.join();
        t2.join();

        System.out.println("Both tables printed.");
    }
    
}
