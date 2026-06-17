package servlet;

import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.PrivateKey;
import java.security.PublicKey;

import javax.crypto.Cipher;

public class RSA {
    public static void main(String[] args) throws Exception {
      
        KeyPair keyPair = generateRSAKeyPair();

       
        saveKeyToFile("public.key", keyPair.getPublic().getEncoded());
        saveKeyToFile("private.key", keyPair.getPrivate().getEncoded());

        
        encryptFile("plaintext.txt", "encrypted.txt", keyPair.getPublic());

        
        decryptFile("encrypted.txt", "decrypted.txt", keyPair.getPrivate());
    }

   
    public static KeyPair generateRSAKeyPair() throws Exception {
        KeyPairGenerator keyPairGenerator = KeyPairGenerator.getInstance("RSA");
        keyPairGenerator.initialize(2048); 
        return keyPairGenerator.generateKeyPair();
    }

    
    public static void saveKeyToFile(String fileName, byte[] keyBytes) throws IOException {
        FileOutputStream fos = new FileOutputStream(fileName);
        fos.write(keyBytes);
        fos.close();
    }

    
    public static void encryptFile(String inputFile, String outputFile, PublicKey publicKey) throws Exception {
        Cipher cipher = Cipher.getInstance("RSA");
        cipher.init(Cipher.ENCRYPT_MODE, publicKey);
        Path inputPath = Paths.get(inputFile);
        byte[] inputBytes = Files.readAllBytes(inputPath);
        byte[] encryptedBytes = cipher.doFinal(inputBytes);
        FileOutputStream fos = new FileOutputStream(outputFile);
        fos.write(encryptedBytes);
        fos.close();
    }

   
    public static void decryptFile(String inputFile, String outputFile, PrivateKey privateKey) throws Exception {
        Cipher cipher = Cipher.getInstance("RSA");
        cipher.init(Cipher.DECRYPT_MODE, privateKey);
        Path inputPath = Paths.get(inputFile);
        byte[] inputBytes = Files.readAllBytes(inputPath);
        byte[] decryptedBytes = cipher.doFinal(inputBytes);
        FileOutputStream fos = new FileOutputStream(outputFile);
        fos.write(decryptedBytes);
        fos.close();
    }
}
