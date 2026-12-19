package wa;

import android.content.Context;
import android.util.TypedValue;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f24969a;

    public c(Context context) {
        k.m(context, "context");
        this.f24969a = context;
    }

    public abstract float a();

    public abstract int b();

    public abstract int c();

    public abstract float d();

    public abstract int e();

    public abstract int f();

    public abstract int g();

    public abstract int h();

    public abstract int i();

    public abstract Float j();

    public final int k(int i6) {
        return (int) this.f24969a.getResources().getDimension(i6);
    }

    public final int l(int i6, int i10) {
        return (int) this.f24969a.getResources().getFraction(i6, i10, 1);
    }

    public abstract int m();

    public final float n(int i6) {
        TypedValue typedValue = new TypedValue();
        this.f24969a.getResources().getValue(i6, typedValue, true);
        return typedValue.getFloat();
    }
}
