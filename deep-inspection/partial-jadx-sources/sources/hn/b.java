package hn;

import com.android.systemui.flags.FlagManager;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f13954a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g f13955b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final bn.c f13956c;

    public b(h hVar, bn.c cVar) {
        this.f13955b = hVar;
        this.f13956c = cVar;
        this.f13954a = hVar.f13975h + '<' + ((kotlin.jvm.internal.e) cVar).b() + '>';
    }

    @Override // hn.g
    public final String a() {
        return this.f13954a;
    }

    @Override // hn.g
    public final boolean c() {
        return this.f13955b.c();
    }

    @Override // hn.g
    public final int d(String str) {
        gi.k.m(str, FlagManager.EXTRA_NAME);
        return this.f13955b.d(str);
    }

    @Override // hn.g
    public final k e() {
        return this.f13955b.e();
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof b)) {
            obj = null;
        }
        b bVar = (b) obj;
        return bVar != null && gi.k.d(this.f13955b, bVar.f13955b) && gi.k.d(bVar.f13956c, this.f13956c);
    }

    @Override // hn.g
    public final int f() {
        return this.f13955b.f();
    }

    @Override // hn.g
    public final String g(int i6) {
        return this.f13955b.g(i6);
    }

    @Override // hn.g
    public final g h(int i6) {
        return this.f13955b.h(i6);
    }

    public final int hashCode() {
        return this.f13954a.hashCode() + (((kotlin.jvm.internal.e) this.f13956c).hashCode() * 31);
    }

    public final String toString() {
        return "ContextDescriptor(kClass: " + this.f13956c + ", original: " + this.f13955b + ')';
    }
}
