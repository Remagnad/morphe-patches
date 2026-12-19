package p2;

import android.graphics.drawable.Drawable;
import bn.o;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class b extends androidx.picker.features.observable.e {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f19580b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b(n2.d dVar, int i6) {
        super(dVar);
        this.f19580b = i6;
    }

    @Override // androidx.picker.features.observable.b
    public final Object a(o oVar) {
        switch (this.f19580b) {
            case 0:
                k.m(oVar, "prop");
                return Boolean.valueOf(((n2.d) this.f2320a).j());
            default:
                k.m(oVar, "prop");
                return ((n2.d) this.f2320a).getIcon();
        }
    }

    @Override // androidx.picker.features.observable.b
    public final void b(o oVar, Object obj) {
        switch (this.f19580b) {
            case 0:
                boolean zBooleanValue = ((Boolean) obj).booleanValue();
                k.m(oVar, "prop");
                ((n2.d) this.f2320a).b(zBooleanValue);
                break;
            default:
                k.m(oVar, "prop");
                ((n2.d) this.f2320a).setIcon((Drawable) obj);
                break;
        }
    }
}
