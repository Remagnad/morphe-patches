package l4;

import android.support.v4.media.n;
import androidx.fragment.app.y;
import java.io.Closeable;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public abstract class b implements Closeable {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final String[] f16711k = new String[128];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f16712e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int[] f16713h = new int[32];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String[] f16714i = new String[32];

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int[] f16715j = new int[32];

    static {
        for (int i6 = 0; i6 <= 31; i6++) {
            f16711k[i6] = String.format("\\u%04x", Integer.valueOf(i6));
        }
        String[] strArr = f16711k;
        strArr[34] = "\\\"";
        strArr[92] = "\\\\";
        strArr[9] = "\\t";
        strArr[8] = "\\b";
        strArr[10] = "\\n";
        strArr[13] = "\\r";
        strArr[12] = "\\f";
    }

    public abstract void N();

    public abstract void U();

    public abstract void Y();

    public abstract void Z();

    public abstract boolean a0();

    public final String b() {
        int i6 = this.f16712e;
        int[] iArr = this.f16713h;
        String[] strArr = this.f16714i;
        int[] iArr2 = this.f16715j;
        StringBuilder sb2 = new StringBuilder("$");
        for (int i10 = 0; i10 < i6; i10++) {
            int i11 = iArr[i10];
            if (i11 == 1 || i11 == 2) {
                sb2.append('[');
                sb2.append(iArr2[i10]);
                sb2.append(']');
            } else if (i11 == 3 || i11 == 4 || i11 == 5) {
                sb2.append('.');
                String str = strArr[i10];
                if (str != null) {
                    sb2.append(str);
                }
            }
        }
        return sb2.toString();
    }

    public abstract boolean b0();

    public abstract double c0();

    public abstract int d0();

    public abstract String e0();

    public abstract int f0();

    public final void g0(int i6) {
        int i10 = this.f16712e;
        int[] iArr = this.f16713h;
        if (i10 == iArr.length) {
            if (i10 == 256) {
                throw new y("Nesting too deep at " + b());
            }
            this.f16713h = Arrays.copyOf(iArr, iArr.length * 2);
            String[] strArr = this.f16714i;
            this.f16714i = (String[]) Arrays.copyOf(strArr, strArr.length * 2);
            int[] iArr2 = this.f16715j;
            this.f16715j = Arrays.copyOf(iArr2, iArr2.length * 2);
        }
        int[] iArr3 = this.f16713h;
        int i11 = this.f16712e;
        this.f16712e = i11 + 1;
        iArr3[i11] = i6;
    }

    public abstract int h0(n nVar);

    public abstract void i0();

    public abstract void j0();

    public final void k0(String str) throws a {
        StringBuilder sbQ = com.honeyspace.ui.common.parser.a.q(str, " at path ");
        sbQ.append(b());
        throw new a(sbQ.toString());
    }
}
