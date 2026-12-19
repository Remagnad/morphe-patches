package xc;

import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.ui.common.taskChangerLayout.RecentStylerEntryPoint;
import com.honeyspace.ui.honeypots.recentscreen.viewmodel.RecentscreenViewModel;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25424e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecentscreenViewModel f25425h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ n(RecentscreenViewModel recentscreenViewModel, int i6) {
        super(0);
        this.f25424e = i6;
        this.f25425h = recentscreenViewModel;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f25424e;
        RecentscreenViewModel recentscreenViewModel = this.f25425h;
        switch (i6) {
            case 0:
                return recentscreenViewModel.f7067e.getSharedPreferences(BnrUtils.RECENTS_SHARED_PREF_KEY, 0);
            default:
                return ((RecentStylerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(recentscreenViewModel.f7067e), RecentStylerEntryPoint.class)).getRecentStyler();
        }
    }
}
