package jn;

import androidx.appcompat.widget.b3;
import com.android.systemui.flags.FlagManager;

/* JADX INFO: loaded from: classes2.dex */
public abstract class m0 implements hn.g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f15806a = 2;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f15807b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final hn.g f15808c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final hn.g f15809d;

    public m0(String str, hn.g gVar, hn.g gVar2) {
        this.f15807b = str;
        this.f15808c = gVar;
        this.f15809d = gVar2;
    }

    @Override // hn.g
    public final String a() {
        return this.f15807b;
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
        throw new IllegalArgumentException(str.concat(" is not a valid map index"));
    }

    @Override // hn.g
    public final hn.k e() {
        return hn.l.f13982c;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof m0)) {
            return false;
        }
        m0 m0Var = (m0) obj;
        return ((gi.k.d(this.f15807b, m0Var.f15807b) ^ true) || (gi.k.d(this.f15808c, m0Var.f15808c) ^ true) || (gi.k.d(this.f15809d, m0Var.f15809d) ^ true)) ? false : true;
    }

    @Override // hn.g
    public final int f() {
        return this.f15806a;
    }

    @Override // hn.g
    public final String g(int i6) {
        return String.valueOf(i6);
    }

    @Override // hn.g
    public final hn.g h(int i6) {
        if (!(i6 >= 0)) {
            throw new IllegalArgumentException(com.honeyspace.ui.common.parser.a.m(b3.f("Illegal index ", i6, ", "), this.f15807b, " expects only non-negative indices").toString());
        }
        int i10 = i6 % 2;
        if (i10 == 0) {
            return this.f15808c;
        }
        if (i10 == 1) {
            return this.f15809d;
        }
        throw new IllegalStateException("Unreached".toString());
    }

    public final int hashCode() {
        return this.f15809d.hashCode() + ((this.f15808c.hashCode() + (this.f15807b.hashCode() * 31)) * 31);
    }

    public final String toString() {
        return this.f15807b + '(' + this.f15808c + ", " + this.f15809d + ')';
    }
}
