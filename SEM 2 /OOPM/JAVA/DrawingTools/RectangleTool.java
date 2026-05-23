package DrawingTools;
public class RectangleTool {
    double length, width;
    RectangleTool (double l, double w) 
    {
        length = l;
        width = w;
    }
    double area(){
        return length*width;
    }
    double perimeter(){
        return 2*(length+width);
    }
    
}
