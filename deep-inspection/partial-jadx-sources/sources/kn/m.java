package kn;

import kotlin.jvm.internal.a0;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends v {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f16591e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f16592h;

    public m(Object obj, boolean z2) {
        gi.k.m(obj, "body");
        this.f16592h = z2;
        this.f16591e = obj.toString();
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || (!gi.k.d(a0.a(m.class), a0.a(obj.getClass())))) {
            return false;
        }
        m mVar = (m) obj;
        return this.f16592h == mVar.f16592h && !(gi.k.d(this.f16591e, mVar.f16591e) ^ true);
    }

    public final int hashCode() {
        return this.f16591e.hashCode() + (Boolean.valueOf(this.f16592h).hashCode() * 31);
    }

    @Override // kn.v
    public final String s() {
        return this.f16591e;
    }

    @Override // kn.v
    public final String toString() {
        String str = this.f16591e;
        if (!this.f16592h) {
            return str;
        }
        StringBuilder sb2 = new StringBuilder();
        ln.o.a(sb2, str);
        String string = sb2.toString();
        gi.k.l(string, "StringBuilder().apply(builderAction).toString()");
        return string;
    }
}
