package it.ping.ping;

import java.io.IOException;
import java.net.InetAddress;
import java.util.GregorianCalendar;

public class Ping implements Runnable {
    private String indirizzo;
    private final int delay = 2000;
    public Ping(String indirizzo){
        this.indirizzo = indirizzo;
    }
    
    @Override
    public void run(){
        try {
            while (!Thread.interrupted()) {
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
            }
        } catch (InterruptedException e) {
            System.out.println("\nPing interrotto su: " + indirizzo);
        } catch (IOException e){
            System.out.println("\nErrore di rete, controlla l'indirizzo inserito: " + indirizzo);
        }
    }
}
