package yi;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.android.view.SemWindowManager;
import com.sec.android.app.launcher.overlayapps.OverlayAppsService;

/* JADX INFO: loaded from: classes2.dex */
public final class g implements SemWindowManager.FoldStateListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26131a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ LogTag f26132b;

    public /* synthetic */ g(LogTag logTag, int i6) {
        this.f26131a = i6;
        this.f26132b = logTag;
    }

    /* JADX WARN: Type inference failed for: r4v2, types: [android.app.Service, com.sec.android.app.launcher.overlayapps.OverlayAppsService] */
    public final void onFoldStateChanged(boolean z2) {
        switch (this.f26131a) {
            case 0:
                LogTagBuildersKt.info((i) this.f26132b, "onFoldStateChanged " + z2);
                ((i) this.f26132b).n().A1();
                break;
            default:
                OverlayAppsService overlayAppsService = (OverlayAppsService) this.f26132b;
                LogTagBuildersKt.info(overlayAppsService, "onFoldStateChanged " + overlayAppsService.f8171q + ", " + z2);
                ?? r10 = (OverlayAppsService) this.f26132b;
                if (!r10.f8174t && r10.f8171q != z2) {
                    r10.f8174t = true;
                    r10.stopSelf();
                    break;
                }
                break;
        }
    }

    public final void onTableModeChanged(boolean z2) {
    }
}
