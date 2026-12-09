package it.chat.chat;

import java.io.IOException;
import java.net.Socket;

public class ClientMain {
    
    public static void main(String[] args) {
        Socket clientSocket;
        try {
            clientSocket = new Socket("127.0.0.1", 4956);
            Thread invioThread = new Thread(new ThreadInvio(clientSocket));
            Thread riceviThread = new Thread(new ThreadRicevi(clientSocket));
            invioThread.start();
            riceviThread.start();
        } catch (IOException e) {
            System.out.println("\n<!> Impossibile connettersi al server <!>");
        }
    }
    
}
