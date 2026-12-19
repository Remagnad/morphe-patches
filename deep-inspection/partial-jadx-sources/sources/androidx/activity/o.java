package androidx.activity;

import java.util.ArrayDeque;

/* JADX INFO: loaded from: classes.dex */
public final class o implements a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final k f660e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ p f661h;

    public o(p pVar, k kVar) {
        this.f661h = pVar;
        this.f660e = kVar;
    }

    @Override // androidx.activity.a
    public final void cancel() {
        p pVar = this.f661h;
        ArrayDeque arrayDeque = pVar.f663b;
        k kVar = this.f660e;
        arrayDeque.remove(kVar);
        kVar.f654b.remove(this);
        kVar.f655c = null;
        pVar.c();
    }
}
