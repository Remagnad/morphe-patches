package ma;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class i0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17624e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i0(ApplistViewModel applistViewModel) {
        super(1);
        this.f17624e = applistViewModel;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        ha.e eVar = (ha.e) obj;
        gi.k.m(eVar, ParserConstants.TAG_ITEM);
        ApplistViewModel applistViewModel = this.f17624e;
        LogTagBuildersKt.info(applistViewModel, "Package changed [REMOVED] : " + eVar);
        ApplistViewModel.s0(applistViewModel, uh.a.O(eVar), new l(applistViewModel, 1), 6);
        return mm.n.f17980a;
    }
}
