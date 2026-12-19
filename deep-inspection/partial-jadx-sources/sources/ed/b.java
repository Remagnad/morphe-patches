package ed;

import bd.f;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f9701e;

    public b(a aVar) {
        this.f9701e = aVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        StackedWidgetViewModel stackedWidgetViewModel = ((f) this.f9701e).f3766k;
        if (!(stackedWidgetViewModel != null) || stackedWidgetViewModel.f0) {
            return null;
        }
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(stackedWidgetViewModel.f7131i, HomeScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 450L, 0.0f, 382, null);
        return null;
    }
}
