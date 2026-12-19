package eb;

import android.content.ComponentCallbacks;
import android.content.Context;
import android.content.res.Configuration;
import android.view.View;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.Honey;
import com.samsung.android.gtscell.data.FieldName;
import com.sec.android.app.launcher.overlayapps.OverlayAppsService;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes2.dex */
public final class q0 implements ComponentCallbacks {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9524e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f9525h;

    public /* synthetic */ q0(int i6, Object obj) {
        this.f9524e = i6;
        this.f9525h = obj;
    }

    /* JADX WARN: Type inference failed for: r3v2, types: [android.app.Service, com.honeyspace.common.log.LogTag, com.sec.android.app.launcher.overlayapps.OverlayAppsService] */
    @Override // android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        View view;
        int i6 = this.f9524e;
        Object obj = this.f9525h;
        switch (i6) {
            case 0:
                gi.k.m(configuration, FieldName.CONFIG);
                ((ProducerScope) obj).mo204trySendJP2dKIU(configuration);
                return;
            default:
                gi.k.m(configuration, "newConfig");
                ?? r10 = (OverlayAppsService) obj;
                LogTagBuildersKt.info((LogTag) r10, "ComponentCallbacks onConfigurationChanged " + r10.f8170p + ", " + configuration);
                if (r10.d(configuration)) {
                    Honey honey = r10.f8169o;
                    if (honey != null && (view = honey.getView()) != null) {
                        view.setVisibility(8);
                    }
                    if (r10.f8174t) {
                        return;
                    }
                    r10.f8174t = true;
                    r10.stopSelf();
                    return;
                }
                h8.y2 y2Var = r10.honeySpaceManagerContainer;
                if (y2Var == null) {
                    gi.k.Z("honeySpaceManagerContainer");
                    throw null;
                }
                Context context = r10.f8166l;
                if (context == null) {
                    gi.k.Z("windowContext");
                    throw null;
                }
                WindowBounds windowBound = y2Var.getWindowBound(context);
                Context context2 = r10.f8166l;
                if (context2 != null) {
                    windowBound.update(context2);
                    return;
                } else {
                    gi.k.Z("windowContext");
                    throw null;
                }
        }
    }

    @Override // android.content.ComponentCallbacks
    public final void onLowMemory() {
    }
}
