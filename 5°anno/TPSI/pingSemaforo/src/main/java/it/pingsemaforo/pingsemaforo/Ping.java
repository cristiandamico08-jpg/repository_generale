package it.pingsemaforo.pingsemaforo;

import java.io.IOException;
import java.util.GregorianCalendar;
import java.net.InetAddress;

public class Ping implements Runnable {
    private String indirizzo;
    private final int delay = 5000;
    Semaforo semaforo;
    boolean ferma = false;
    
    public Ping(String indirizzo, Semaforo semaforo){
        this.indirizzo = indirizzo;
        this.semaforo = semaforo;
    }
    
    public void run(){
        try {
            while(!Thread.interrupted()){
                InetAddress address = InetAddress.getByName(indirizzo);
                long finish = 0;
                long start = new GregorianCalendar().getTimeInMillis();
                if (address.isReachable(5000)) {
                    finish = new GregorianCalendar().getTimeInMillis();
                    System.out.println("\nPing: " + address.getHostName() + "\nTempo: "  + (finish - start) + "ms");
                } else {
                    System.out.println("\nRichiesta scaduta!\nIndirizzo [" + address.getHostName() + "] non raggiungibile.");
                }
                Thread.sleep(delay);
                if (ferma) {
                    semaforo.blocca();
                }
                ferma = false;
            }
        } catch (InterruptedException e) {
            System.out.println("\nPing interrotto su: " + indirizzo);
        } catch (IOException e){
            System.out.println("\nErrore di rete, controlla l'indirizzo inserito: " + indirizzo);
        }
    }
    
    public void ferma(){
        ferma = true;
    }
}