package ma;

import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17571e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(ApplistViewModel applistViewModel) {
        super(2);
        this.f17571e = applistViewModel;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        AppItem appItem = (AppItem) obj;
        boolean zBooleanValue = ((Boolean) obj2).booleanValue();
        gi.k.m(appItem, "appItem");
        if (!zBooleanValue) {
            appItem.updatePromiseItem(this.f17571e.f6665l);
        }
        return mm.n.f17980a;
    }
}
