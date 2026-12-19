package sm;

import gi.k;
import java.io.ByteArrayOutputStream;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends ByteArrayOutputStream {
    public a() {
        super(8193);
    }

    public final byte[] N() {
        byte[] bArr = ((ByteArrayOutputStream) this).buf;
        k.l(bArr, "buf");
        return bArr;
    }
}
