package ta;

import android.content.Context;
import android.view.WindowInsets;
import android.view.WindowManager;
import androidx.fragment.app.y;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.SupportedGridStyle;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.samsung.android.lib.episode.EternalContract;

/* JADX INFO: loaded from: classes2.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f22983a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SupportedGridStyle f22984b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final DeviceStatusSource f22985c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f22986d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TaskbarUtil f22987e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final mm.j f22988f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final k f22989g;

    public l(Context context, CoverSyncHelper coverSyncHelper, int i6, SupportedGridStyle supportedGridStyle, DeviceStatusSource deviceStatusSource, boolean z2, TaskbarUtil taskbarUtil) {
        k jVar;
        gi.k.m(context, "context");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        com.honeyspace.ui.common.parser.a.u(i6, EternalContract.EXTRA_DEVICE_TYPE);
        gi.k.m(supportedGridStyle, "supportedGridStyle");
        gi.k.m(deviceStatusSource, "deviceStatusSource");
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.f22983a = context;
        this.f22984b = supportedGridStyle;
        this.f22985c = deviceStatusSource;
        this.f22986d = z2;
        this.f22987e = taskbarUtil;
        this.f22988f = gi.k.G(new r9.b(10, this));
        int i10 = a().getBaseScreenSize().y;
        int i11 = a().getBaseScreenSize().x;
        Object systemService = context.getSystemService("window");
        gi.k.k(systemService, "null cannot be cast to non-null type android.view.WindowManager");
        gi.k.l(((WindowManager) systemService).getCurrentWindowMetrics().getWindowInsets().getInsetsIgnoringVisibility(WindowInsets.Type.systemBars()), "context.getSystemService…pe.systemBars()\n        )");
        if (i6 == 0) {
            throw null;
        }
        int i12 = i6 - 1;
        if (i12 == 0) {
            jVar = new j(context, i11, i10, a(), supportedGridStyle, 1);
        } else if (i12 == 1) {
            jVar = new m(context, i11, i10, a(), supportedGridStyle);
        } else if (i12 != 2) {
            if (i12 != 3) {
                throw new y();
            }
            jVar = new j(context, i11, i10, a(), supportedGridStyle, 1);
        } else {
            jVar = DeviceStatusSource.DefaultImpls.isCoverState$default(deviceStatusSource, false, 1, null) ? new i(context, i11, i10, a(), supportedGridStyle) : coverSyncHelper.isCoverSyncedDisplay() ? new h(context, i11, i10, a(), supportedGridStyle) : new j(context, i11, i10, a(), supportedGridStyle, 0);
        }
        this.f22989g = jVar;
    }

    public final WindowBounds a() {
        return (WindowBounds) this.f22988f.getValue();
    }
}
