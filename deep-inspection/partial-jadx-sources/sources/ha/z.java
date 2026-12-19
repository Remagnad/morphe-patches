package ha;

import android.content.Context;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class z extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13020e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f13021h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f13022i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ z(int i6, int i10, Object obj) {
        super(0);
        this.f13020e = i10;
        this.f13022i = obj;
        this.f13021h = i6;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f13020e;
        int i10 = this.f13021h;
        Object obj = this.f13022i;
        switch (i6) {
            case 0:
                return Integer.valueOf(((a0) obj).J(R.fraction.screen_grid_page_indicator_height_ratio, i10));
            case 1:
                invoke();
                return nVar;
            default:
                cb.h hVar = (cb.h) obj;
                HoneySpaceUtility honeySpaceUtility = ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(hVar.f4413e), SingletonEntryPoint.class)).getHoneySpaceUtility();
                Context context = hVar.f4413e;
                WindowBounds windowBound = honeySpaceUtility.getWindowBound(context);
                if (i10 == 3 || i10 == 4 || i10 == 5) {
                    windowBound.update(context);
                }
                return windowBound;
        }
    }

    public final void invoke() {
        int i6 = this.f13020e;
        int i10 = this.f13021h;
        Object obj = this.f13022i;
        switch (i6) {
            case 1:
                ApplistViewModel.a((ApplistViewModel) obj, i10);
                break;
            default:
                HotseatViewModel hotseatViewModel = (HotseatViewModel) obj;
                LogTagBuildersKt.warn(hotseatViewModel, "There is no item. " + i10 + ", items:" + hotseatViewModel.P);
                break;
        }
    }
}
