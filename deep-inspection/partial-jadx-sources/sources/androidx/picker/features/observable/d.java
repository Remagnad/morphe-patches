package androidx.picker.features.observable;

import bn.o;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class d implements b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f2319a = "";

    @Override // androidx.picker.features.observable.b
    public final Object a(o oVar) {
        k.m(oVar, "prop");
        return this.f2319a;
    }

    @Override // androidx.picker.features.observable.b
    public final void b(o oVar, Object obj) {
        String str = (String) obj;
        k.m(oVar, "prop");
        k.m(str, "value");
        this.f2319a = str;
    }
}
