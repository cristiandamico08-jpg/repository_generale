package it.pingsemaforo.pingsemaforo;

import java.util.ArrayList;
import java.util.Scanner;

public class PingMain {
    private static ArrayList<Thread> threads = new ArrayList<Thread>();
    private static ArrayList<Ping> pings = new ArrayList<Ping>();
    private static Semaforo semaforo = new Semaforo();
    
    private Scanner scanner = new Scanner(System.in);
        
    private PingMain(){
        String input = "";
        do {            
            fermaTutti();
            System.out.print("\nInserisci indirizzo ip: ");
            input = scanner.nextLine();
            Ping ping = new Ping(input, semaforo);
            Thread pingThread = new Thread(ping);
            System.out.println("\nPing avviato.\n - Premi [Enter] per aggiungere un nuovo IP.\n - Premi [Q] e poi [Enter] per uscire.");
            pingThread.start();
            avviaTutti();
            threads.add(pingThread);
            pings.add(ping);
            input = scanner.nextLine();
        } while (!input.equals("Q") && !input.equals("q"));
        for (Thread t : threads) {
            t.interrupt();
            try {
                t.join();
            } catch (InterruptedException e) {
                System.out.println("\n<!> Thread interrotto in modo errato <!>");
            }
        }
        scanner.close();
        System.out.println("\n\n\nProcesso terminato!");
    }
    
    public static void main(String[] args){
        new PingMain();
    }
    
    private static void fermaTutti(){
        for (Ping p : pings) {
            p.ferma();
        }
    }
    
    private static void avviaTutti(){
        semaforo.avvia();
    }
    
}
