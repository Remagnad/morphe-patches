package bn;

import androidx.appcompat.widget.b3;
import androidx.fragment.app.y;
import kotlin.jvm.internal.c0;

/* JADX INFO: loaded from: classes2.dex */
public final class r {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final /* synthetic */ int f3909c = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f3910a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final p f3911b;

    static {
        new r(0, null);
    }

    public r(int i6, c0 c0Var) {
        String str;
        this.f3910a = i6;
        this.f3911b = c0Var;
        if ((i6 == 0) == (c0Var == null)) {
            return;
        }
        if (i6 == 0) {
            str = "Star projection must have no type specified.";
        } else {
            str = "The projection variance " + android.support.v4.media.e.D(i6) + " requires type to be specified.";
        }
        throw new IllegalArgumentException(str.toString());
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof r)) {
            return false;
        }
        r rVar = (r) obj;
        return this.f3910a == rVar.f3910a && gi.k.d(this.f3911b, rVar.f3911b);
    }

    public final int hashCode() {
        int i6 = this.f3910a;
        int iG = (i6 == 0 ? 0 : b3.g(i6)) * 31;
        p pVar = this.f3911b;
        return iG + (pVar != null ? pVar.hashCode() : 0);
    }

    public final String toString() {
        int i6 = this.f3910a;
        int i10 = i6 == 0 ? -1 : q.f3908a[b3.g(i6)];
        if (i10 == -1) {
            return "*";
        }
        p pVar = this.f3911b;
        if (i10 == 1) {
            return String.valueOf(pVar);
        }
        if (i10 == 2) {
            return "in " + pVar;
        }
        if (i10 != 3) {
            throw new y();
        }
        return "out " + pVar;
    }
}
