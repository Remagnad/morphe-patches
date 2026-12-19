package ma;

import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class x0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17715e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x0(ApplistViewModel applistViewModel) {
        super(1);
        this.f17715e = applistViewModel;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        ApplistViewModel.h(this.f17715e, ((Number) obj).intValue());
        return mm.n.f17980a;
    }
}
