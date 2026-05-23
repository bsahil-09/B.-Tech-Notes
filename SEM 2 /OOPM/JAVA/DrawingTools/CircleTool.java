/*class circletool */
package DrawingTools;
public class CircleTool{
    double radius;
    CircleTool (double radius) 
    {
        this.radius=radius;
    }
    double area(){
        return Math.PI*radius*radius;
    }
    double perimeter(){
        return 2*Math.PI*radius;
    }
    
}





















