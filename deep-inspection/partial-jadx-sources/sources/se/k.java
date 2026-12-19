package se;

import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ n f22505e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(n nVar) {
        super(1);
        this.f22505e = nVar;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        View view = (View) obj;
        gi.k.m(view, "it");
        n nVar = this.f22505e;
        nVar.getClass();
        nVar.h(nVar.u().getRecent().getValue().getTaskLockIconSize(), view);
        return mm.n.f17980a;
    }
}
