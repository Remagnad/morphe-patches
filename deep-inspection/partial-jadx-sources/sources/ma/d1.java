package ma;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class d1 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17581e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17582h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d1(ApplistViewModel applistViewModel, int i6) {
        super(0);
        this.f17581e = i6;
        this.f17582h = applistViewModel;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f17581e;
        ApplistViewModel applistViewModel = this.f17582h;
        switch (i6) {
            case 0:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(applistViewModel.f6648e), SingletonEntryPoint.class)).getSALoggingHelper();
            default:
                return applistViewModel.f6677p.getCurrentDisplay();
        }
    }
}
