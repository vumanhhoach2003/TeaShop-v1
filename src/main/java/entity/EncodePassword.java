package entity;

import java.security.MessageDigest;
import java.util.Base64;

public class EncodePassword {

    public static String toSHA1(String string) {
        String salt = "shadhaskdjwieqowejqwihewjdhsajd";
        String result = null;

        string = string + salt;

        try {
            byte[] dataBytes = string.getBytes("UTF-8");
            MessageDigest md = MessageDigest.getInstance("SHA-1");
            result = Base64.getEncoder().encodeToString(md.digest(dataBytes));
        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }

    public static void main(String[] args) {
        System.out.println(toSHA1("admin123"));
    }
}