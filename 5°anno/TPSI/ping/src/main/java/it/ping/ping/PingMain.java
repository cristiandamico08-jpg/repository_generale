package it.ping.ping;

import java.util.Scanner;

public class PingMain {
    private Scanner scanner = new Scanner(System.in);
    
    private PingMain(){
        String input = "";
        do{
            System.out.print("\nInserisci l'IP da testare: ");
            input = scanner.nextLine();
            Thread pingThread = new Thread(new Ping(input));
            System.out.println("\nPing avviato!\nPremi [Enter] per cambiare IP, premi [Q] e poi [Enter] per uscire.");
            pingThread.start();
            input = scanner.nextLine();
            pingThread.interrupt();
            try {
                pingThread.join();
            } catch (InterruptedException e) {
                System.out.println("\n<!> Thread interrotto in modo errato <!>");
            }
        } while (!input.equals("Q") && !input.equals("q"));
        scanner.close();
        System.out.println("\n\n\nProcesso terminato!");
    }
    
    public static void main(String[] args){
        new PingMain();
    }
}
