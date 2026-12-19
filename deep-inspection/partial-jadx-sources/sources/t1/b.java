package t1;

import android.graphics.drawable.Drawable;
import bn.o;

/* JADX INFO: loaded from: classes.dex */
public final class b extends androidx.picker.features.observable.e {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ n2.e f22698b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(n2.e eVar, n2.e eVar2) {
        super(eVar);
        this.f22698b = eVar2;
    }

    @Override // androidx.picker.features.observable.b
    public final Object a(o oVar) {
        return this.f22698b.f18017c;
    }

    @Override // androidx.picker.features.observable.b
    public final void b(o oVar, Object obj) {
        this.f22698b.f18017c = (Drawable) obj;
    }
}
