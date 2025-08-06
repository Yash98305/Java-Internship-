import java.io.BufferedReader;
import java.io.FileReader;
import java.io.*;
public class ReadFile {
    public static void main(String[] args) throws IOException {
        String path = "a.txt";
        File file = new File(path);
        FileReader fr = new FileReader(file);
        BufferedReader br = new BufferedReader(fr);
        int c ; ;
        while((c=br.read())!=-1){

            System.out.println((char) c);
        }
    }
}
