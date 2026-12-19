package xm;

import bn.o;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Object f25753a;

    @Override // xm.c
    public final Object getValue(Object obj, o oVar) {
        k.m(oVar, "property");
        Object obj2 = this.f25753a;
        if (obj2 != null) {
            return obj2;
        }
        throw new IllegalStateException("Property " + oVar.getName() + " should be initialized before get.");
    }

    @Override // xm.d
    public final void setValue(Object obj, o oVar, Object obj2) {
        k.m(oVar, "property");
        k.m(obj2, "value");
        this.f25753a = obj2;
    }
}
