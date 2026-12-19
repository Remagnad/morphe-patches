package androidx.fragment.app;

import java.util.HashSet;

/* JADX INFO: loaded from: classes.dex */
public abstract class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final u1 f2152a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final u0.d f2153b;

    public k(u1 u1Var, u0.d dVar) {
        this.f2152a = u1Var;
        this.f2153b = dVar;
    }

    public final void a() {
        u1 u1Var = this.f2152a;
        HashSet hashSet = u1Var.f2212e;
        if (hashSet.remove(this.f2153b) && hashSet.isEmpty()) {
            u1Var.b();
        }
    }

    public final boolean b() {
        u1 u1Var = this.f2152a;
        int iC = android.support.v4.media.e.c(u1Var.f2210c.mView);
        int i6 = u1Var.f2208a;
        return iC == i6 || !(iC == 2 || i6 == 2);
    }
}
