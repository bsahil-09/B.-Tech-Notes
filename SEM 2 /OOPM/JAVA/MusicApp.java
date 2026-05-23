import java.util.Scanner;

interface Playable{
    void play();
}

class MusicPlayer implements Playable{
    String songName;
    int duration; 
    public MusicPlayer(String name, int dur){
        songName= name;
        duration = dur;
    }

    @Override
    public void play(){
        System.out.println("Now Playing :" + songName);
        System.out.println("Duration :" + duration + "seconds");
    }
}

public class MusicApp {
    public static void main(String args[]){
        Scanner sc =new Scanner(System.in);
        System.out.print("enter song name :");
        String song = sc.nextLine();
        System.out.println("Enter duration in seconds:");
        int dur = sc.nextInt();
        MusicPlayer m = new MusicPlayer(song, dur);
        m.play();
    }
    
}
