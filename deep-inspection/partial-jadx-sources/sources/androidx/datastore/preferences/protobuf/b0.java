package androidx.datastore.preferences.protobuf;

import java.nio.ByteBuffer;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes.dex */
public abstract class b0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Charset f1730a = Charset.forName("UTF-8");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final byte[] f1731b;

    static {
        Charset.forName("ISO-8859-1");
        byte[] bArr = new byte[0];
        f1731b = bArr;
        ByteBuffer.wrap(bArr);
        if ((0 - 0) + 0 <= Integer.MAX_VALUE) {
            return;
        }
        try {
            throw d0.f();
        } catch (d0 e3) {
            throw new IllegalArgumentException(e3);
        }
    }

    public static int a(long j10) {
        return (int) (j10 ^ (j10 >>> 32));
    }

    public static z b(Object obj, Object obj2) {
        z zVar = (z) ((b) obj);
        w wVar = (w) zVar.d(y.NEW_BUILDER);
        wVar.c();
        w.d(wVar.f1889h, zVar);
        b bVar = (b) obj2;
        if (!wVar.f1888e.getClass().isInstance(bVar)) {
            throw new IllegalArgumentException("mergeFrom(MessageLite) can only merge messages of the same type.");
        }
        wVar.c();
        w.d(wVar.f1889h, (z) bVar);
        return wVar.b();
    }
}
