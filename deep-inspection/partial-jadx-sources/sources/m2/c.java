package m2;

import bn.o;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class c extends androidx.picker.features.observable.e {
    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(n2.d dVar) {
        super(dVar);
        k.m(dVar, "base");
    }

    @Override // androidx.picker.features.observable.b
    public final Object a(o oVar) {
        k.m(oVar, "prop");
        return Boolean.valueOf(((n2.d) this.f2320a).g());
    }

    @Override // androidx.picker.features.observable.b
    public final void b(o oVar, Object obj) {
        boolean zBooleanValue = ((Boolean) obj).booleanValue();
        k.m(oVar, "prop");
        ((n2.d) this.f2320a).a(zBooleanValue);
    }
}
