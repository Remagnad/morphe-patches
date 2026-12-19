package androidx.fragment.app;

import androidx.lifecycle.Lifecycle;

/* JADX INFO: loaded from: classes.dex */
public final class h1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f2112a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Fragment f2113b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f2114c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f2115d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f2116e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f2117f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f2118g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Lifecycle.State f2119h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Lifecycle.State f2120i;

    public h1() {
    }

    public h1(Fragment fragment, int i6) {
        this.f2112a = i6;
        this.f2113b = fragment;
        this.f2114c = false;
        Lifecycle.State state = Lifecycle.State.RESUMED;
        this.f2119h = state;
        this.f2120i = state;
    }

    public h1(int i6, Fragment fragment) {
        this.f2112a = i6;
        this.f2113b = fragment;
        this.f2114c = true;
        Lifecycle.State state = Lifecycle.State.RESUMED;
        this.f2119h = state;
        this.f2120i = state;
    }
}
