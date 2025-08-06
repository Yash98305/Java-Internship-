 class CreateThread extends Thread{
    String s;
    int data;
    CreateThread(String s,int data){
        this.s = s;
        this.data = data;
    }
    public void run(){
        for(int i=1;i<=data;i++){
System.out.println(i + " " +  s);
        }
    }
}
public class Thread2 {
    public static void main(String[] args) {
        CreateThread a = new CreateThread("Print A",20);
        CreateThread b = new CreateThread("Print B",30);
        CreateThread c = new CreateThread("Print C",15);
        a.start();
        b.start();
        c.start();
    }
}
