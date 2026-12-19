package ma;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class j0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17626e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j0(ApplistViewModel applistViewModel) {
        super(1);
        this.f17626e = applistViewModel;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        List list = (List) obj;
        gi.k.m(list, "removed");
        String strConcat = "Package removed : ".concat(nm.m.M0(list, null, null, null, fa.d.f10845q, 31));
        ApplistViewModel applistViewModel = this.f17626e;
        LogTagBuildersKt.info(applistViewModel, strConcat);
        if (!list.isEmpty()) {
            ApplistViewModel.s0(applistViewModel, list, new l(applistViewModel, 2), 6);
        }
        return mm.n.f17980a;
    }
}
