package k3;

import f3.a0;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class a implements h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f16044e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object[] f16045h;

    public a(String str, Object[] objArr) {
        k.m(str, "query");
        this.f16044e = str;
        this.f16045h = objArr;
    }

    @Override // k3.h
    public final String N() {
        return this.f16044e;
    }

    @Override // k3.h
    public final void U(a0 a0Var) {
        e2.b.a(a0Var, this.f16045h);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public a(String str) {
        this(str, null);
        k.m(str, "query");
    }
}
