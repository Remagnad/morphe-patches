package androidx.datastore.preferences.protobuf;

import java.util.Collections;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class t {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ int f1848c = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f1 f1849a = new f1(16);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f1850b;

    static {
        new t(0);
    }

    public t() {
    }

    public static void b(o oVar, c2 c2Var, int i6, Object obj) {
        if (c2Var == c2.f1738j) {
            oVar.U(i6, 3);
            ((b) obj).c(oVar);
            oVar.U(i6, 4);
            return;
        }
        oVar.U(i6, c2Var.f1742h);
        switch (c2Var.ordinal()) {
            case 0:
                oVar.N(Double.doubleToRawLongBits(((Double) obj).doubleValue()));
                break;
            case 1:
                oVar.L(Float.floatToRawIntBits(((Float) obj).floatValue()));
                break;
            case 2:
                oVar.Y(((Long) obj).longValue());
                break;
            case 3:
                oVar.Y(((Long) obj).longValue());
                break;
            case 4:
                oVar.P(((Integer) obj).intValue());
                break;
            case 5:
                oVar.N(((Long) obj).longValue());
                break;
            case 6:
                oVar.L(((Integer) obj).intValue());
                break;
            case 7:
                oVar.F(((Boolean) obj).booleanValue() ? (byte) 1 : (byte) 0);
                break;
            case 8:
                if (!(obj instanceof h)) {
                    oVar.T((String) obj);
                } else {
                    oVar.J((h) obj);
                }
                break;
            case 9:
                ((b) obj).c(oVar);
                break;
            case 10:
                oVar.R((b) obj);
                break;
            case 11:
                if (!(obj instanceof h)) {
                    byte[] bArr = (byte[]) obj;
                    oVar.H(bArr, bArr.length);
                } else {
                    oVar.J((h) obj);
                }
                break;
            case 12:
                oVar.W(((Integer) obj).intValue());
                break;
            case 13:
                oVar.P(((Integer) obj).intValue());
                break;
            case 14:
                oVar.L(((Integer) obj).intValue());
                break;
            case 15:
                oVar.N(((Long) obj).longValue());
                break;
            case 16:
                int iIntValue = ((Integer) obj).intValue();
                oVar.W((iIntValue >> 31) ^ (iIntValue << 1));
                break;
            case 17:
                long jLongValue = ((Long) obj).longValue();
                oVar.Y((jLongValue >> 63) ^ (jLongValue << 1));
                break;
        }
    }

    public final void a() {
        if (this.f1850b) {
            return;
        }
        f1 f1Var = this.f1849a;
        if (!f1Var.f1781j) {
            if (f1Var.i() > 0) {
                android.support.v4.media.e.w(f1Var.h(0).getKey());
                throw null;
            }
            Iterator it = f1Var.j().iterator();
            if (it.hasNext()) {
                android.support.v4.media.e.w(((Map.Entry) it.next()).getKey());
                throw null;
            }
        }
        if (!f1Var.f1781j) {
            f1Var.f1780i = f1Var.f1780i.isEmpty() ? Collections.emptyMap() : Collections.unmodifiableMap(f1Var.f1780i);
            f1Var.f1783l = f1Var.f1783l.isEmpty() ? Collections.emptyMap() : Collections.unmodifiableMap(f1Var.f1783l);
            f1Var.f1781j = true;
        }
        this.f1850b = true;
    }

    public final Object clone() {
        t tVar = new t();
        f1 f1Var = this.f1849a;
        if (f1Var.i() > 0) {
            Map.Entry entryH = f1Var.h(0);
            android.support.v4.media.e.w(entryH.getKey());
            entryH.getValue();
            throw null;
        }
        Iterator it = f1Var.j().iterator();
        if (!it.hasNext()) {
            return tVar;
        }
        Map.Entry entry = (Map.Entry) it.next();
        android.support.v4.media.e.w(entry.getKey());
        entry.getValue();
        throw null;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof t)) {
            return false;
        }
        return this.f1849a.equals(((t) obj).f1849a);
    }

    public final int hashCode() {
        return this.f1849a.hashCode();
    }

    public t(int i6) {
        a();
        a();
    }
}
