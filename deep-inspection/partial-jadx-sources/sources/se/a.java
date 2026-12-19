package se;

import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ b f22475e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(b bVar) {
        super(1);
        this.f22475e = bVar;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        View view = (View) obj;
        gi.k.m(view, "it");
        b bVar = this.f22475e;
        bVar.C = view;
        bVar.I();
        bVar.h(bVar.u().getRecent().getValue().getTaskLockIconSize(), view);
        return mm.n.f17980a;
    }
}
