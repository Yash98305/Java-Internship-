import java.io.*;

class CreateFile{
    public static void main(String[] args) throws IOException{
    String path = "a.txt";
      File f = new File(path);
      FileWriter fw = new FileWriter(f,true);
      BufferedWriter bw = new BufferedWriter(fw);
      bw.write("hello");
      bw.write("hello");

      System.out.println("done");
      bw.close();
      fw.close();
    }
}