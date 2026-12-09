package it.chat.chat;

import java.io.IOException;
import java.io.PrintWriter;
import java.net.Socket;
import java.util.Scanner;

public class ThreadInvio implements Runnable {
    private Scanner scanner;
    private PrintWriter out;
    
    public ThreadInvio(Socket socket) throws IOException{
        scanner = new Scanner(System.in);
        out = new PrintWriter(socket.getOutputStream(), true);
    }
    
    @Override
    public void run(){
        String messaggio;
        boolean primo = true;
        while (!Thread.interrupted()) {            
            if (primo) {
                System.out.print("\nInserisci nickname: ");
            }
            messaggio = scanner.nextLine();
            out.println(messaggio);
            if (primo) {
                System.out.println("\nBenvenuto [" + messaggio + "]!\n");
                primo = false;
            }
        }
    }
}
