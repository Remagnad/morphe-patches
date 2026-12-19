package j8;

import com.honeyspace.common.log.LogTagBuildersKt;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import javax.crypto.Cipher;
import javax.crypto.CipherOutputStream;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.spec.IvParameterSpec;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: loaded from: classes.dex */
public final class c1 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14905e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ d1 f14906h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c1(d1 d1Var, int i6) {
        super(1);
        this.f14905e = i6;
        this.f14906h = d1Var;
    }

    public final InputStream a(FileInputStream fileInputStream) {
        int i6 = this.f14905e;
        d1 d1Var = this.f14906h;
        switch (i6) {
            case 1:
                gi.k.m(fileInputStream, "fis");
                if (d1Var.f14918l) {
                    return fileInputStream;
                }
                return d1Var.f14920n.a(fileInputStream, d1Var.f14926t, d1Var.f14929x);
            case 2:
                gi.k.m(fileInputStream, "fis");
                if (d1Var.f14918l) {
                    return fileInputStream;
                }
                return d1Var.f14920n.a(fileInputStream, d1Var.f14926t, d1Var.f14929x);
            default:
                gi.k.m(fileInputStream, "fis");
                if (d1Var.f14918l) {
                    return fileInputStream;
                }
                return d1Var.f14920n.a(fileInputStream, d1Var.f14926t, d1Var.f14929x);
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) throws NoSuchPaddingException, NoSuchAlgorithmException, IOException, InvalidKeyException, InvalidAlgorithmParameterException {
        SecretKeySpec secretKeySpecB;
        switch (this.f14905e) {
            case 0:
                FileOutputStream fileOutputStream = (FileOutputStream) obj;
                gi.k.m(fileOutputStream, "fos");
                d1 d1Var = this.f14906h;
                if (d1Var.f14918l) {
                    return fileOutputStream;
                }
                String str = d1Var.f14926t;
                int i6 = d1Var.f14929x;
                k kVar = d1Var.f14920n;
                kVar.getClass();
                gi.k.m(str, "sessionKey");
                Cipher cipher = Cipher.getInstance("AES/CBC/PKCS5Padding");
                byte[] bArr = new byte[cipher.getBlockSize()];
                new SecureRandom().nextBytes(bArr);
                fileOutputStream.write(bArr);
                byte[] bArr2 = new byte[16];
                if (i6 == 1) {
                    new SecureRandom().nextBytes(bArr2);
                    fileOutputStream.write(bArr2);
                }
                try {
                    secretKeySpecB = k.b(str, i6, bArr2);
                    break;
                } catch (Exception e3) {
                    LogTagBuildersKt.warn(kVar, "encryptStream secretKey Exception : " + e3);
                    secretKeySpecB = null;
                }
                cipher.init(1, secretKeySpecB, new IvParameterSpec(bArr));
                return new CipherOutputStream(fileOutputStream, cipher);
            case 1:
                return a((FileInputStream) obj);
            case 2:
                return a((FileInputStream) obj);
            default:
                return a((FileInputStream) obj);
        }
    }
}
