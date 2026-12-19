package com.samsung.app.honeyspace.edge.backup;

import android.util.Log;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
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

/* JADX INFO: loaded from: classes2.dex */
public abstract class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static Cipher f7836a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static SecretKeySpec f7837b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static byte[] f7838c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static String f7839d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final SecureRandom f7840e = new SecureRandom();

    public static void a(Closeable... closeableArr) {
        for (Closeable closeable : closeableArr) {
            if (closeable != null) {
                try {
                    closeable.close();
                } catch (IOException e3) {
                    Log.e("Edge.Encryption", e3.getMessage());
                }
            }
        }
    }

    public static File b(int i6, String str, String str2, String str3) throws Throwable {
        Throwable th2;
        Closeable closeable;
        FileInputStream fileInputStream;
        Throwable e3;
        FileOutputStream fileOutputStream;
        File file = new File(com.honeyspace.ui.common.parser.a.k(str, "/", str3));
        File file2 = new File(com.honeyspace.ui.common.parser.a.k(str, "/", str2));
        Closeable closeable2 = null;
        try {
            try {
                if (!file2.exists()) {
                    a(null, null, null);
                    return null;
                }
                if (!file.exists() && !file.createNewFile()) {
                    Log.e("Edge.Encryption", "fail to make new decryptfile ".concat(str3));
                    a(null, null, null);
                    return null;
                }
                if (file2.length() > 0) {
                    fileInputStream = new FileInputStream(file2);
                    try {
                        CipherInputStream cipherInputStreamC = c(fileInputStream, i6);
                        if (cipherInputStreamC == null) {
                            a(cipherInputStreamC, null, fileInputStream);
                            return null;
                        }
                        try {
                            fileOutputStream = new FileOutputStream(file);
                            try {
                                byte[] bArr = new byte[1024];
                                while (true) {
                                    int i10 = cipherInputStreamC.read(bArr, 0, 1024);
                                    if (i10 == -1) {
                                        break;
                                    }
                                    fileOutputStream.write(bArr, 0, i10);
                                }
                                closeable2 = cipherInputStreamC;
                            } catch (IOException | InvalidAlgorithmParameterException | InvalidKeyException | NoSuchAlgorithmException | InvalidKeySpecException e10) {
                                e3 = e10;
                                closeable2 = fileOutputStream;
                                Closeable closeable3 = closeable2;
                                closeable2 = cipherInputStreamC;
                                closeable = closeable3;
                                try {
                                    Log.e("Edge.Encryption", e3.getMessage());
                                    a(closeable2, closeable, fileInputStream);
                                } catch (Throwable th3) {
                                    th2 = th3;
                                    a(closeable2, closeable, fileInputStream);
                                    throw th2;
                                }
                            } catch (Throwable th4) {
                                th2 = th4;
                                closeable2 = fileOutputStream;
                                Closeable closeable4 = closeable2;
                                closeable2 = cipherInputStreamC;
                                closeable = closeable4;
                                a(closeable2, closeable, fileInputStream);
                                throw th2;
                            }
                        } catch (IOException | InvalidAlgorithmParameterException | InvalidKeyException | NoSuchAlgorithmException | InvalidKeySpecException e11) {
                            e3 = e11;
                        } catch (Throwable th5) {
                            th2 = th5;
                        }
                    } catch (IOException | InvalidAlgorithmParameterException | InvalidKeyException | NoSuchAlgorithmException | InvalidKeySpecException e12) {
                        e3 = e12;
                        closeable = null;
                    } catch (Throwable th6) {
                        th2 = th6;
                        closeable = null;
                    }
                } else {
                    fileInputStream = null;
                    fileOutputStream = null;
                }
                a(closeable2, fileOutputStream, fileInputStream);
                return file;
            } catch (IOException | InvalidAlgorithmParameterException | InvalidKeyException | NoSuchAlgorithmException | InvalidKeySpecException e13) {
                e3 = e13;
                closeable = null;
                fileInputStream = null;
            }
        } catch (Throwable th7) {
            th2 = th7;
            closeable = null;
            fileInputStream = null;
        }
    }

    public static CipherInputStream c(FileInputStream fileInputStream, int i6) throws InvalidKeyException, InvalidAlgorithmParameterException {
        byte[] bArr = new byte[f7836a.getBlockSize()];
        if (fileInputStream.read(bArr) < 0) {
            return null;
        }
        IvParameterSpec ivParameterSpec = new IvParameterSpec(bArr);
        if (i6 == 1) {
            byte[] bArr2 = new byte[16];
            f7838c = bArr2;
            if (fileInputStream.read(bArr2) < 0) {
                return null;
            }
            f7837b = f();
        } else {
            f7837b = g();
        }
        f7836a.init(2, f7837b, ivParameterSpec);
        return new CipherInputStream(fileInputStream, f7836a);
    }

    public static File d(File file, String str, int i6) throws Throwable {
        Throwable e3;
        Throwable th2;
        Object obj;
        Closeable closeable;
        Closeable closeable2;
        File file2 = new File(str);
        Object obj2 = null;
        closeable = null;
        Closeable closeable3 = null;
        cipherOutputStreamE = null;
        CipherOutputStream cipherOutputStreamE = null;
        Closeable closeable4 = null;
        obj2 = null;
        try {
            try {
                if (!file2.exists() && !file2.createNewFile()) {
                    Log.e("Edge.Encryption", "fail to make new encryptedfile " + str);
                    a(null, null, null);
                    return null;
                }
                if (file.length() > 0) {
                    FileInputStream fileInputStream = new FileInputStream(file);
                    try {
                        FileOutputStream fileOutputStream = new FileOutputStream(file2);
                        try {
                            cipherOutputStreamE = e(fileOutputStream, i6);
                            byte[] bArr = new byte[1024];
                            while (true) {
                                int i10 = fileInputStream.read(bArr, 0, 1024);
                                if (i10 == -1) {
                                    break;
                                }
                                cipherOutputStreamE.write(bArr, 0, i10);
                            }
                            closeable2 = fileOutputStream;
                            closeable = cipherOutputStreamE;
                            closeable4 = fileInputStream;
                        } catch (IOException | RuntimeException | InvalidAlgorithmParameterException | InvalidKeyException | NoSuchAlgorithmException | InvalidKeySpecException e10) {
                            e3 = e10;
                            obj = fileOutputStream;
                            closeable3 = cipherOutputStreamE;
                            obj2 = fileInputStream;
                            try {
                                Log.e("Edge.Encryption", e3.getMessage());
                                a(obj2, closeable3, obj);
                            } catch (Throwable th3) {
                                th2 = th3;
                                a(obj2, closeable3, obj);
                                throw th2;
                            }
                        } catch (Throwable th4) {
                            th2 = th4;
                            obj = fileOutputStream;
                            closeable3 = cipherOutputStreamE;
                            obj2 = fileInputStream;
                            a(obj2, closeable3, obj);
                            throw th2;
                        }
                    } catch (IOException | RuntimeException | InvalidAlgorithmParameterException | InvalidKeyException | NoSuchAlgorithmException | InvalidKeySpecException e11) {
                        e3 = e11;
                        obj2 = fileInputStream;
                        obj = obj2;
                        Log.e("Edge.Encryption", e3.getMessage());
                        a(obj2, closeable3, obj);
                        return file2;
                    } catch (Throwable th5) {
                        th2 = th5;
                        obj2 = fileInputStream;
                        obj = obj2;
                        a(obj2, closeable3, obj);
                        throw th2;
                    }
                } else {
                    closeable = null;
                    closeable2 = null;
                }
                a(closeable4, closeable, closeable2);
                return file2;
            } catch (Throwable th6) {
                th2 = th6;
            }
        } catch (IOException | RuntimeException | InvalidAlgorithmParameterException | InvalidKeyException | NoSuchAlgorithmException | InvalidKeySpecException e12) {
            e3 = e12;
        }
    }

    public static CipherOutputStream e(FileOutputStream fileOutputStream, int i6) throws IOException, InvalidKeyException, InvalidAlgorithmParameterException {
        byte[] bArr = new byte[f7836a.getBlockSize()];
        SecureRandom secureRandom = f7840e;
        secureRandom.nextBytes(bArr);
        IvParameterSpec ivParameterSpec = new IvParameterSpec(bArr);
        fileOutputStream.write(bArr);
        if (i6 == 1) {
            byte[] bArr2 = new byte[16];
            secureRandom.nextBytes(bArr2);
            f7838c = bArr2;
            fileOutputStream.write(bArr2);
            f7837b = f();
        } else {
            f7837b = g();
        }
        f7836a.init(1, f7837b, ivParameterSpec);
        return new CipherOutputStream(fileOutputStream, f7836a);
    }

    public static SecretKeySpec f() {
        return new SecretKeySpec(SecretKeyFactory.getInstance("PBKDF2WithHmacSHA1").generateSecret(new PBEKeySpec(f7839d.toCharArray(), f7838c, 1000, 256)).getEncoded(), "AES");
    }

    public static SecretKeySpec g() throws NoSuchAlgorithmException {
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        messageDigest.update(f7839d.getBytes(StandardCharsets.UTF_8));
        byte[] bArr = new byte[16];
        System.arraycopy(messageDigest.digest(), 0, bArr, 0, 16);
        return new SecretKeySpec(bArr, "AES");
    }

    public static void h(String str) throws NoSuchAlgorithmException {
        f7839d = str;
        MessageDigest messageDigest = MessageDigest.getInstance("SHA-256");
        messageDigest.update(f7839d.getBytes(StandardCharsets.UTF_8));
        byte[] bArr = new byte[16];
        System.arraycopy(messageDigest.digest(), 0, bArr, 0, 16);
        f7836a = Cipher.getInstance("AES/CBC/PKCS5Padding");
        f7837b = new SecretKeySpec(bArr, "AES");
    }
}
