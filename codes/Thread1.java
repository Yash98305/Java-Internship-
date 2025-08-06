class EvenNumber extends Thread{
    public void run(){
        for(int i=0;i<=50;i=i+2){
            System.out.println(i);
             try {
                Thread.sleep(400);
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }
    }
}
class OddNumber extends Thread{
   public void run(){
        for(int i=1;i<=50;i=i+2){
            System.out.println(i);
             try {
                Thread.sleep(400); 
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }
    }
}
class Thread1{
    
    
    public static void main(String[] args) {
       EvenNumber e = new EvenNumber();
       OddNumber o = new OddNumber();
       e.start();
       o.start(); 
    }
}