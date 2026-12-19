package ma;

import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class f1 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17609e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f1(ApplistViewModel applistViewModel) {
        super(0);
        this.f17609e = applistViewModel;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        return Integer.valueOf(gi.k.d(this.f17609e.f6667l1, PreferenceDataSource.SortType.CUSTOM_GRID.name()) ? 1 : 0);
    }
}
