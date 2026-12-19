package androidx.core.graphics.drawable;

import android.graphics.PorterDuff;
import androidx.versionedparcelable.CustomVersionedParcelable;
import s0.d;

/* JADX INFO: loaded from: classes.dex */
public class IconCompat extends CustomVersionedParcelable {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final PorterDuff.Mode f1664c = PorterDuff.Mode.SRC_IN;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f1665a = -1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final PorterDuff.Mode f1666b = f1664c;

    public final String toString() {
        String str;
        int iA;
        int i6 = this.f1665a;
        if (i6 == -1) {
            return "null";
        }
        StringBuilder sb2 = new StringBuilder("Icon(typ=");
        switch (i6) {
            case 1:
                str = "BITMAP";
                break;
            case 2:
                str = "RESOURCE";
                break;
            case 3:
                str = "DATA";
                break;
            case 4:
                str = "URI";
                break;
            case 5:
                str = "BITMAP_MASKABLE";
                break;
            case 6:
                str = "URI_MASKABLE";
                break;
            default:
                str = "UNKNOWN";
                break;
        }
        sb2.append(str);
        switch (i6) {
            case 1:
            case 5:
                sb2.append(" size=");
                throw null;
            case 2:
                sb2.append(" pkg=null id=");
                Object[] objArr = new Object[1];
                if (i6 == -1) {
                    iA = d.a(null);
                } else {
                    if (i6 != 2) {
                        throw new IllegalStateException("called getResId() on " + this);
                    }
                    iA = 0;
                }
                objArr[0] = Integer.valueOf(iA);
                sb2.append(String.format("0x%08x", objArr));
                break;
            case 3:
                sb2.append(" len=0");
                break;
            case 4:
            case 6:
                sb2.append(" uri=null");
                break;
        }
        PorterDuff.Mode mode = f1664c;
        PorterDuff.Mode mode2 = this.f1666b;
        if (mode2 != mode) {
            sb2.append(" mode=");
            sb2.append(mode2);
        }
        sb2.append(")");
        return sb2.toString();
    }
}
