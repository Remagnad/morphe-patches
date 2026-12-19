package ma;

import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class h0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17619e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h0(ApplistViewModel applistViewModel) {
        super(1);
        this.f17619e = applistViewModel;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        ha.e eVar = (ha.e) obj;
        gi.k.m(eVar, "updateItem");
        ((fa.q) this.f17619e.f6654h).t(eVar);
        return mm.n.f17980a;
    }
}
