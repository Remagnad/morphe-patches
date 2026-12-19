package t6;

import android.graphics.Typeface;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public final class b extends s {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Typeface f22777l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final a f22778m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f22779n;

    public b(a aVar, Typeface typeface) {
        this.f22777l = typeface;
        this.f22778m = aVar;
    }

    @Override // xn.s
    public final void T(int i6) {
        if (this.f22779n) {
            return;
        }
        this.f22778m.c(this.f22777l);
    }

    @Override // xn.s
    public final void U(Typeface typeface, boolean z2) {
        if (this.f22779n) {
            return;
        }
        this.f22778m.c(typeface);
    }
}
