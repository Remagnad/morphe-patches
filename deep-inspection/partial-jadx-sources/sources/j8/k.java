package j8;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.spec.InvalidKeySpecException;
import javax.crypto.Cipher;
import javax.crypto.CipherInputStream;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.SecretKey;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.PBEKeySpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: loaded from: classes.dex */
public final class k implements LogTag {
    public static SecretKeySpec b(String str, int i6, byte[] bArr) throws InvalidKeySpecException, NoSuchAlgorithmException {
        if (i6 == 1) {
            char[] charArray = str.toCharArray();
            gi.k.l(charArray, "this as java.lang.String).toCharArray()");
            SecretKeyFactory secretKeyFactory = SecretKeyFactory.getInstance("PBKDF2WithHmacSHA1");
            gi.k.l(secretKeyFactory, "getInstance(\"PBKDF2WithHmacSHA1\")");
            SecretKey secretKeyGenerateSecret = secretKeyFactory.generateSecret(new PBEKeySpec(charArray, bArr, 1000, 256));
            gi.k.l(secretKeyGenerateSecret, "keyFactory.generateSecret(keySpec)");
            return new SecretKeySpec(secretKeyGenerateSecret.getEncoded(), "AES");
        }
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        gi.k.l(messageDigest, "getInstance(\"SHA-256\")");
        Charset charset = StandardCharsets.UTF_8;
        gi.k.l(charset, "UTF_8");
        byte[] bytes = str.getBytes(charset);
        gi.k.l(bytes, "this as java.lang.String).getBytes(charset)");
        messageDigest.update(bytes);
        byte[] bArr2 = new byte[16];
        System.arraycopy(messageDigest.digest(), 0, bArr2, 0, 16);
        return new SecretKeySpec(bArr2, "AES");
    }

    public final CipherInputStream a(InputStream inputStream, String str, int i6) throws NoSuchPaddingException, NoSuchAlgorithmException, IOException, InvalidKeyException, InvalidAlgorithmParameterException {
        gi.k.m(inputStream, "inputStream");
        gi.k.m(str, "sessionKey");
        Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
        gi.k.l(cipher, "getInstance(\"AES/CBC/PKCS5Padding\")");
        byte[] bArr = new byte[cipher.getBlockSize()];
        SecretKeySpec secretKeySpecB = null;
        if (inputStream.read(bArr) < 0) {
            return null;
        }
        byte[] bArr2 = new byte[16];
        if (i6 == 1) {
            inputStream.read(bArr2);
        }
        try {
            secretKeySpecB = b(str, i6, bArr2);
        } catch (Exception e3) {
            LogTagBuildersKt.warn(this, "decryptStream secretKey Exception : " + e3);
        }
        cipher.init(2, secretKeySpecB, new IvParameterSpec(bArr));
        return new CipherInputStream(inputStream, cipher);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "FileCryptHelper";
    }
}
