package androidx.fragment.app;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public abstract class i1 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f2129b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f2130c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f2131d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f2132e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f2133f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f2134g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f2136i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f2137j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public CharSequence f2138k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f2139l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public CharSequence f2140m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ArrayList f2141n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ArrayList f2142o;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f2128a = new ArrayList();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f2135h = true;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f2143p = false;

    public final void b(h1 h1Var) {
        this.f2128a.add(h1Var);
        h1Var.f2115d = this.f2129b;
        h1Var.f2116e = this.f2130c;
        h1Var.f2117f = this.f2131d;
        h1Var.f2118g = this.f2132e;
    }

    public abstract void c(int i6, Fragment fragment, String str, int i10);

    public final void d(Fragment fragment, int i6) {
        if (i6 == 0) {
            throw new IllegalArgumentException("Must use non-zero containerViewId");
        }
        c(i6, fragment, null, 2);
    }

    public final void e() {
        this.f2133f = 0;
    }
}
