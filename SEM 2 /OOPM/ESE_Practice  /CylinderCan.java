public class CylinderCan {
    int radius;
    int height;

    CylinderCan(){
        this.radius = 1;
        this.height = 1;

    }

    CylinderCan(int radius, int height){
        this.radius = radius;
        this.height = height;
    }

    double CSA(){
        return 2*3.14*radius*height;
    }
    double volume(){
        return 3.14*radius*radius*height;
    }

    void display(){
        System.out.println("Radius : "+radius);
        System.out.println("Height : "+ height);
        System.out.println("CSA : "+CSA());
        System.out.println("Volume : "+volume());
    }

    public static void main(String args[]){
        System.out.println("Defauly constructor ");
        CylinderCan c1 = new CylinderCan();
        c1.display();
        System.out.println("Parameterized constructor ");
        CylinderCan c2 = new CylinderCan(6,7);
        c2.display();
    }
}

