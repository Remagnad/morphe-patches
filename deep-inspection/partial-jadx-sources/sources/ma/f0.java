package ma;

import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class f0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17608e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f0(ApplistViewModel applistViewModel) {
        super(1);
        this.f17608e = applistViewModel;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        AppItem appItem = (AppItem) obj;
        gi.k.m(appItem, "appItem");
        appItem.updatePromiseItem(this.f17608e.f6665l);
        return mm.n.f17980a;
    }
}
