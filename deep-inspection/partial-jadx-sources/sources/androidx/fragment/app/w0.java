package androidx.fragment.app;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class w0 implements v0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f2227a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f2228b = 1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ x0 f2229c;

    public w0(x0 x0Var, int i6) {
        this.f2229c = x0Var;
        this.f2227a = i6;
    }

    @Override // androidx.fragment.app.v0
    public final boolean a(ArrayList arrayList, ArrayList arrayList2) {
        Fragment fragment = this.f2229c.f2272y;
        if (fragment == null || this.f2227a >= 0 || !fragment.getChildFragmentManager().P()) {
            return this.f2229c.R(arrayList, arrayList2, null, this.f2227a, this.f2228b);
        }
        return false;
    }
}
