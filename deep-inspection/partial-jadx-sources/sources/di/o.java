package di;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.BnrUtils;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.Charset;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.security.spec.InvalidKeySpecException;
import javax.crypto.Cipher;
import javax.crypto.CipherInputStream;
import javax.crypto.CipherOutputStream;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.PBEKeySpec;
import javax.crypto.spec.SecretKeySpec;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class o implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f8939e = "AppsEdge.Encryption";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Cipher f8940h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public SecretKeySpec f8941i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public byte[] f8942j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public String f8943k;

    @Inject
    public o() {
    }

    public final File a(int i6, String str) {
        gi.k.m(str, BnrUtils.FILE_PATH);
        File file = new File(str.concat("/decrypt_appsedge.xml"));
        File file2 = new File(str.concat("/encrypt_appsedge.xml"));
        if (!file2.exists()) {
            LogTagBuildersKt.warn(this, "decrypt: file is not found.".concat("encrypt_appsedge.xml"));
            return null;
        }
        if (!file.exists() && !file.createNewFile()) {
            return null;
        }
        if (file2.length() <= 0) {
            return file;
        }
        try {
            FileInputStream fileInputStream = new FileInputStream(file2);
            try {
                CipherInputStream cipherInputStreamB = b(fileInputStream, i6);
                try {
                    FileOutputStream fileOutputStream = new FileOutputStream(file);
                    try {
                        byte[] bArr = new byte[1024];
                        while (true) {
                            int i10 = cipherInputStreamB.read(bArr, 0, 1024);
                            if (i10 == -1) {
                                break;
                            }
                            fileOutputStream.write(bArr, 0, i10);
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                k9.c.l(cipherInputStreamB, th);
                                throw th2;
                            }
                        }
                        k9.c.l(fileOutputStream, null);
                        k9.c.l(cipherInputStreamB, null);
                        k9.c.l(fileInputStream, null);
                    } catch (Throwable th3) {
                        try {
                            throw th3;
                        } catch (Throwable th4) {
                            k9.c.l(fileOutputStream, th3);
                            throw th4;
                        }
                    }
                } catch (Throwable th5) {
                    throw th5;
                }
            } catch (Throwable th6) {
                try {
                    throw th6;
                } catch (Throwable th7) {
                    k9.c.l(fileInputStream, th6);
                    throw th7;
                }
            }
        } catch (IOException e3) {
            LogTagBuildersKt.errorInfo(this, "decrypt() " + e3);
        } catch (InvalidAlgorithmParameterException e10) {
            LogTagBuildersKt.errorInfo(this, "decrypt() " + e10);
        } catch (InvalidKeyException e11) {
            LogTagBuildersKt.errorInfo(this, "decrypt() " + e11);
        } catch (NoSuchAlgorithmException e12) {
            LogTagBuildersKt.errorInfo(this, "decrypt() " + e12);
        } catch (InvalidKeySpecException e13) {
            LogTagBuildersKt.errorInfo(this, "decrypt() " + e13);
        } catch (Exception e14) {
            LogTagBuildersKt.errorInfo(this, "decrypt() " + e14);
        }
        return file;
    }

    public final CipherInputStream b(FileInputStream fileInputStream, int i6) throws IOException, InvalidKeyException, InvalidAlgorithmParameterException {
        Cipher cipher = this.f8940h;
        gi.k.j(cipher);
        byte[] bArr = new byte[cipher.getBlockSize()];
        fileInputStream.read(bArr);
        IvParameterSpec ivParameterSpec = new IvParameterSpec(bArr);
        if (i6 == 1) {
            byte[] bArr2 = new byte[16];
            this.f8942j = bArr2;
            fileInputStream.read(bArr2);
            this.f8941i = e();
        } else {
            this.f8941i = f();
        }
        Cipher cipher2 = this.f8940h;
        gi.k.j(cipher2);
        cipher2.init(2, this.f8941i, ivParameterSpec);
        return new CipherInputStream(fileInputStream, this.f8940h);
    }

    public final File c(File file, String str, int i6) {
        gi.k.m(str, "encryptFilename");
        if (file == null) {
            return null;
        }
        File file2 = new File(str);
        if (!file2.exists() && !file2.createNewFile()) {
            return null;
        }
        if (file.length() <= 0) {
            return file2;
        }
        try {
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(file2);
                try {
                    CipherOutputStream cipherOutputStreamD = d(fileOutputStream, i6);
                    try {
                        byte[] bArr = new byte[1024];
                        while (true) {
                            int i10 = fileInputStream.read(bArr, 0, 1024);
                            if (i10 == -1) {
                                break;
                            }
                            cipherOutputStreamD.write(bArr, 0, i10);
                            try {
                                throw th;
                            } catch (Throwable th2) {
                                k9.c.l(fileOutputStream, th);
                                throw th2;
                            }
                        }
                        k9.c.l(cipherOutputStreamD, null);
                        k9.c.l(fileOutputStream, null);
                        k9.c.l(fileInputStream, null);
                    } catch (Throwable th3) {
                        try {
                            throw th3;
                        } catch (Throwable th4) {
                            k9.c.l(cipherOutputStreamD, th3);
                            throw th4;
                        }
                    }
                } catch (Throwable th5) {
                    throw th5;
                }
            } catch (Throwable th6) {
                try {
                    throw th6;
                } catch (Throwable th7) {
                    k9.c.l(fileInputStream, th6);
                    throw th7;
                }
            }
        } catch (IOException e3) {
            LogTagBuildersKt.errorInfo(this, "encrypt() " + e3);
        } catch (RuntimeException e10) {
            LogTagBuildersKt.errorInfo(this, "encrypt() " + e10);
        } catch (InvalidAlgorithmParameterException e11) {
            LogTagBuildersKt.errorInfo(this, "encrypt() " + e11);
        } catch (InvalidKeyException e12) {
            LogTagBuildersKt.errorInfo(this, "encrypt() " + e12);
        } catch (NoSuchAlgorithmException e13) {
            LogTagBuildersKt.errorInfo(this, "encrypt() " + e13);
        } catch (InvalidKeySpecException e14) {
            LogTagBuildersKt.errorInfo(this, "encrypt() " + e14);
        } catch (Exception e15) {
            LogTagBuildersKt.errorInfo(this, "encrypt() " + e15);
        }
        return file2;
    }

    public final CipherOutputStream d(FileOutputStream fileOutputStream, int i6) throws IOException, InvalidKeyException, InvalidAlgorithmParameterException {
        Cipher cipher = this.f8940h;
        gi.k.j(cipher);
        byte[] bArr = new byte[cipher.getBlockSize()];
        new SecureRandom().nextBytes(bArr);
        IvParameterSpec ivParameterSpec = new IvParameterSpec(bArr);
        fileOutputStream.write(bArr);
        if (i6 == 1) {
            byte[] bArr2 = new byte[16];
            new SecureRandom().nextBytes(bArr2);
            this.f8942j = bArr2;
            fileOutputStream.write(bArr2);
            this.f8941i = e();
        } else {
            this.f8941i = f();
        }
        Cipher cipher2 = this.f8940h;
        gi.k.j(cipher2);
        cipher2.init(1, this.f8941i, ivParameterSpec);
        return new CipherOutputStream(fileOutputStream, this.f8940h);
    }

    public final SecretKeySpec e() {
        String str = this.f8943k;
        gi.k.j(str);
        char[] charArray = str.toCharArray();
        gi.k.l(charArray, "this as java.lang.String).toCharArray()");
        return new SecretKeySpec(SecretKeyFactory.getInstance("PBKDF2WithHmacSHA1").generateSecret(new PBEKeySpec(charArray, this.f8942j, 1000, 256)).getEncoded(), "AES");
    }

    public final SecretKeySpec f() throws NoSuchAlgorithmException {
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        String str = this.f8943k;
        gi.k.j(str);
        Charset charsetForName = Charset.forName("UTF-8");
        gi.k.l(charsetForName, "forName(charsetName)");
        byte[] bytes = str.getBytes(charsetForName);
        gi.k.l(bytes, "this as java.lang.String).getBytes(charset)");
        messageDigest.update(bytes);
        byte[] bArr = new byte[16];
        System.arraycopy(messageDigest.digest(), 0, bArr, 0, 16);
        return new SecretKeySpec(bArr, "AES");
    }

    public final void g(String str) {
        this.f8943k = str;
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        String str2 = this.f8943k;
        gi.k.j(str2);
        Charset charsetForName = Charset.forName("UTF-8");
        gi.k.l(charsetForName, "forName(charsetName)");
        byte[] bytes = str2.getBytes(charsetForName);
        gi.k.l(bytes, "this as java.lang.String).getBytes(charset)");
        messageDigest.update(bytes);
        byte[] bArr = new byte[16];
        System.arraycopy(messageDigest.digest(), 0, bArr, 0, 16);
        this.f8940h = Cipher.getInstance("AES/CBC/PKCS5Padding");
        this.f8941i = new SecretKeySpec(bArr, "AES");
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8939e;
    }
}
