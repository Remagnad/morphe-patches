package androidx.datastore.preferences.protobuf;

import androidx.appcompat.widget.b3;
import java.io.Serializable;
import java.nio.charset.Charset;
import java.util.Arrays;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public abstract class h implements Iterable, Serializable {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final i f1785h = new i(b0.f1731b);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final g f1786i;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f1787e = 0;

    static {
        int i6 = 0;
        f1786i = d.a() ? new g(1, i6) : new g(i6, i6);
    }

    public static int t(int i6, int i10, int i11) {
        int i12 = i10 - i6;
        if ((i6 | i10 | i12 | (i11 - i10)) >= 0) {
            return i12;
        }
        if (i6 < 0) {
            throw new IndexOutOfBoundsException(b3.d("Beginning index: ", i6, " < 0"));
        }
        if (i10 < i6) {
            throw new IndexOutOfBoundsException(android.support.v4.media.e.m("Beginning index larger than ending index: ", i6, ", ", i10));
        }
        throw new IndexOutOfBoundsException(android.support.v4.media.e.m("End index: ", i10, " >= ", i11));
    }

    public static i u(byte[] bArr, int i6, int i10) {
        byte[] bArrCopyOfRange;
        int i11 = i6 + i10;
        t(i6, i11, bArr.length);
        switch (f1786i.f1784e) {
            case 0:
                bArrCopyOfRange = Arrays.copyOfRange(bArr, i6, i11);
                break;
            default:
                byte[] bArr2 = new byte[i10];
                System.arraycopy(bArr, i6, bArr2, 0, i10);
                bArrCopyOfRange = bArr2;
                break;
        }
        return new i(bArrCopyOfRange);
    }

    @Override // java.lang.Iterable
    public final Iterator iterator() {
        return new e(this);
    }

    public abstract byte s(int i6);

    public abstract int size();

    /* JADX INFO: renamed from: v, reason: merged with bridge method [inline-methods] */
    public final int hashCode() {
        int i6 = this.f1787e;
        if (i6 == 0) {
            int size = size();
            i iVar = (i) this;
            int iZ = iVar.z() + 0;
            int i10 = size;
            for (int i11 = iZ; i11 < iZ + size; i11++) {
                i10 = (i10 * 31) + iVar.f1789j[i11];
            }
            i6 = i10 == 0 ? 1 : i10;
            this.f1787e = i6;
        }
        return i6;
    }

    public abstract byte w(int i6);

    /* JADX INFO: renamed from: x, reason: merged with bridge method [inline-methods] */
    public final String toString() {
        return String.format("<ByteString@%s size=%d>", Integer.toHexString(System.identityHashCode(this)), Integer.valueOf(size()));
    }

    public final String y() {
        Charset charset = b0.f1730a;
        if (size() == 0) {
            return "";
        }
        i iVar = (i) this;
        return new String(iVar.f1789j, iVar.z(), iVar.size(), charset);
    }
}
