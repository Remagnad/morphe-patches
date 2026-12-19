package u4;

import android.os.Bundle;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public abstract class x extends p {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final q f23670s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(n nVar, Bundle bundle) {
        super(nVar, bundle);
        gi.k.m(nVar, "refsSupplier");
        this.f23670s = nVar;
    }

    /* JADX WARN: Code duplicated, block: B:9:0x000c  */
    public static boolean m(File[] fileArr) {
        boolean z2;
        if (fileArr != null) {
            z2 = fileArr.length == 0;
        }
        return true ^ z2;
    }

    public final byte[] n(File file) {
        byte[] bArr;
        gi.k.m(file, "file");
        try {
            FileInputStream fileInputStream = new FileInputStream(file);
            try {
                int iAvailable = fileInputStream.available();
                if (iAvailable > 0) {
                    k(file.getName() + " file size : " + iAvailable);
                    bArr = new byte[iAvailable];
                    fileInputStream.read(bArr);
                } else {
                    bArr = null;
                }
                k9.c.l(fileInputStream, null);
                return bArr;
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    k9.c.l(fileInputStream, th2);
                    throw th3;
                }
            }
        } catch (IOException unused) {
            throw new IllegalStateException((this.f23638j + ", Failed to create inputStream.").toString());
        }
    }

    public final File[] o(String str) {
        File externalFilesDir = ((n) this.f23670s).f23623e.getExternalFilesDir(str);
        if (externalFilesDir != null && externalFilesDir.exists()) {
            return externalFilesDir.listFiles();
        }
        k("dir is not exist : ".concat(str));
        return null;
    }
}
