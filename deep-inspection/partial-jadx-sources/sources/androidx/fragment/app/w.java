package androidx.fragment.app;

import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes.dex */
public final class w extends z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ n.a f2222a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ AtomicReference f2223b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ c.a f2224c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ androidx.activity.result.b f2225d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Fragment f2226e;

    public w(Fragment fragment, n.a aVar, AtomicReference atomicReference, c.a aVar2, androidx.activity.result.b bVar) {
        this.f2226e = fragment;
        this.f2222a = aVar;
        this.f2223b = atomicReference;
        this.f2224c = aVar2;
        this.f2225d = bVar;
    }

    @Override // androidx.fragment.app.z
    public final void a() {
        Fragment fragment = this.f2226e;
        this.f2223b.set(((androidx.activity.result.h) this.f2222a.apply(null)).c(fragment.generateActivityResultKey(), fragment, this.f2224c, this.f2225d));
    }
}
