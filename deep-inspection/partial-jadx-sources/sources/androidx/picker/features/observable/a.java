package androidx.picker.features.observable;

import bn.o;
import com.samsung.android.gtscell.data.GtsItemBuilder;
import com.samsung.android.gtscell.data.GtsSupplier;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class a implements b, GtsSupplier {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f2315a;

    public /* synthetic */ a(boolean z2) {
        this.f2315a = z2;
    }

    @Override // androidx.picker.features.observable.b
    public Object a(o oVar) {
        k.m(oVar, "prop");
        return Boolean.valueOf(this.f2315a);
    }

    @Override // androidx.picker.features.observable.b
    public void b(o oVar, Object obj) {
        boolean zBooleanValue = ((Boolean) obj).booleanValue();
        k.m(oVar, "prop");
        this.f2315a = zBooleanValue;
    }

    @Override // com.samsung.android.gtscell.data.GtsSupplier
    public Object get(Object obj) {
        GtsItemBuilder gtsItemBuilder = (GtsItemBuilder) obj;
        k.m(gtsItemBuilder, "t");
        return gtsItemBuilder.setBoolean(this.f2315a).build();
    }
}
