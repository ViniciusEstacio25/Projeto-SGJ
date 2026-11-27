package framework.util;

import java.io.UnsupportedEncodingException;
import java.math.BigInteger;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class Hash {

    private Hash() {}
    
    public static String stringToHash(String string, String algorithm) throws NoSuchAlgorithmException, UnsupportedEncodingException {
        MessageDigest md = MessageDigest.getInstance(algorithm);
        byte[] digest = md.digest(string.getBytes("UTF-8"));
        String hex = new BigInteger(1, digest).toString(16);
        int expectedLength = digest.length * 2;
        while (hex.length() < expectedLength) {
            hex = "0" + hex;
        }
        return hex;
    }
}
