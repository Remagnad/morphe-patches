package jn;

import com.android.systemui.flags.FlagManager;
import java.util.Set;

/* JADX INFO: loaded from: classes2.dex */
public final class y0 implements hn.g, k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f15855a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Set f15856b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final hn.g f15857c;

    public y0(hn.g gVar) {
        gi.k.m(gVar, "original");
        this.f15857c = gVar;
        this.f15855a = gVar.a() + "?";
        this.f15856b = tm.a.d(gVar);
    }

    @Override // hn.g
    public final String a() {
        return this.f15855a;
    }

    @Override // jn.k
    public final Set b() {
        return this.f15856b;
    }

    @Override // hn.g
    public final boolean c() {
        return true;
    }

    @Override // hn.g
    public final int d(String str) {
        gi.k.m(str, FlagManager.EXTRA_NAME);
        return this.f15857c.d(str);
    }

    @Override // hn.g
    public final hn.k e() {
        return this.f15857c.e();
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof y0) {
            return !(gi.k.d(this.f15857c, ((y0) obj).f15857c) ^ true);
        }
        return false;
    }

    @Override // hn.g
    public final int f() {
        return this.f15857c.f();
    }

    @Override // hn.g
    public final String g(int i6) {
        return this.f15857c.g(i6);
    }

    @Override // hn.g
    public final hn.g h(int i6) {
        return this.f15857c.h(i6);
    }

    public final int hashCode() {
        return this.f15857c.hashCode() * 31;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.f15857c);
        sb2.append('?');
        return sb2.toString();
    }
}
