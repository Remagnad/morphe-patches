package t5;

import android.os.RemoteException;
import android.util.Log;
import java.io.UnsupportedEncodingException;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public abstract class g extends v5.b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f22771e;

    public g(byte[] bArr) {
        if (!(bArr.length == 25)) {
            throw new IllegalArgumentException();
        }
        this.f22771e = Arrays.hashCode(bArr);
    }

    public static byte[] a0(String str) {
        try {
            return str.getBytes("ISO-8859-1");
        } catch (UnsupportedEncodingException e3) {
            throw new AssertionError(e3);
        }
    }

    public abstract byte[] Z();

    public final boolean equals(Object obj) {
        if (obj != null && (obj instanceof v5.a)) {
            try {
                v5.a aVar = (v5.a) obj;
                if (((g) aVar).f22771e != this.f22771e) {
                    return false;
                }
                return Arrays.equals(Z(), (byte[]) new y5.a(((g) aVar).Z()).f25968e);
            } catch (RemoteException e3) {
                Log.e("GoogleCertificates", "Failed to get Google certificates from remote", e3);
            }
        }
        return false;
    }

    public final int hashCode() {
        return this.f22771e;
    }
}
