package jn;

import androidx.appcompat.widget.b3;
import com.android.systemui.flags.FlagManager;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e0 implements hn.g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f15769a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final hn.g f15770b;

    public e0(hn.g gVar) {
        this.f15770b = gVar;
    }

    @Override // hn.g
    public final boolean c() {
        return false;
    }

    @Override // hn.g
    public final int d(String str) {
        gi.k.m(str, FlagManager.EXTRA_NAME);
        Integer numE0 = dn.l.e0(str);
        if (numE0 != null) {
            return numE0.intValue();
        }
        throw new IllegalArgumentException(str.concat(" is not a valid list index"));
    }

    @Override // hn.g
    public final hn.k e() {
        return hn.l.f13981b;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e0)) {
            return false;
        }
        e0 e0Var = (e0) obj;
        return gi.k.d(this.f15770b, e0Var.f15770b) && gi.k.d(a(), e0Var.a());
    }

    @Override // hn.g
    public final int f() {
        return this.f15769a;
    }

    @Override // hn.g
    public final String g(int i6) {
        return String.valueOf(i6);
    }

    @Override // hn.g
    public final hn.g h(int i6) {
        if (i6 >= 0) {
            return this.f15770b;
        }
        StringBuilder sbF = b3.f("Illegal index ", i6, ", ");
        sbF.append(a());
        sbF.append(" expects only non-negative indices");
        throw new IllegalArgumentException(sbF.toString().toString());
    }

    public final int hashCode() {
        return a().hashCode() + (this.f15770b.hashCode() * 31);
    }

    public final String toString() {
        return a() + '(' + this.f15770b + ')';
    }
}
