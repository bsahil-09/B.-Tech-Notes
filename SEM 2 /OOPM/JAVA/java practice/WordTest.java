class TextStats{
    String word;
    TextStats(String word){
        this.word = word.toLowerCase();
    }
    int countVowels(){
        int count=0;
        for ("aeiou".indexOf(c) != -1)count++;
        return count;
    }

    int countConsonants(){
        int count =0;
        for (char c: word.toCharArray())
            if(Character.isLetter(c) && "aeiou".indexOf(c) == -1) 
                count++;
            return count;
            

    }
}
public class WordTest {
    
}
