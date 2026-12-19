package ma;

import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class y0 extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17719e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y0(ApplistViewModel applistViewModel) {
        super(2);
        this.f17719e = applistViewModel;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        this.f17719e.q0(((Number) obj).intValue(), (IconItem) obj2);
        return mm.n.f17980a;
    }
}
