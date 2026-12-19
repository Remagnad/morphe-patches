package wa;

import android.content.Context;
import android.graphics.Insets;
import android.view.WindowInsets;
import android.view.WindowManager;
import androidx.appcompat.widget.b3;
import androidx.fragment.app.y;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.ui.common.ModelFeature;
import gi.k;
import javax.inject.Inject;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f24970a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j f24971b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c f24972c;

    @Inject
    public d(Context context, DeviceStatusSource deviceStatusSource) {
        c eVar;
        k.m(context, "context");
        k.m(deviceStatusSource, "deviceStatusSource");
        this.f24970a = context;
        j jVarG = k.G(new r9.b(11, this));
        this.f24971b = jVarG;
        Object systemService = context.getSystemService("window");
        k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        Insets insetsIgnoringVisibility = ((WindowManager) systemService).getCurrentWindowMetrics().getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
        k.l(insetsIgnoringVisibility, "context.getSystemService…displayCutout()\n        )");
        int height = ((WindowBounds) jVarG.getValue()).getHeight();
        int width = (((WindowBounds) jVarG.getValue()).getWidth() - insetsIgnoringVisibility.left) - insetsIgnoringVisibility.right;
        ModelFeature.Companion companion = ModelFeature.Companion;
        int iG = b3.g(companion.isTabletModel() ? 2 : companion.isFoldModel() ? 3 : companion.isFlipModel() ? 4 : 1);
        if (iG == 0) {
            eVar = new e(context, width, height);
        } else if (iG == 1) {
            eVar = new f(context, width, height, ((WindowBounds) jVarG.getValue()).isLandscape());
        } else if (iG != 2) {
            if (iG != 3) {
                throw new y();
            }
            eVar = new e(context, width, height);
        } else {
            eVar = DeviceStatusSource.DefaultImpls.isCoverState$default(deviceStatusSource, false, 1, null) ? new e(context, width, height) : new b(context, width, height);
        }
        this.f24972c = eVar;
    }
}
