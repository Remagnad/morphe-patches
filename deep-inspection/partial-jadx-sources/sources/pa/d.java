package pa;

import android.content.Context;
import androidx.fragment.app.y;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FlipIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FoldFrontIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FoldMainIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.PhoneIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.TabletIconStyleFactory;
import com.samsung.android.lib.episode.EternalContract;
import gi.k;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f19928a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f19929b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final DeviceStatusSource f19930c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final j f19931d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f19932e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final c f19933f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f19934g;

    public d(Context context, int i6, DeviceStatusSource deviceStatusSource, boolean z2) {
        c bVar;
        AbsIconStyleFactory phoneIconStyleFactory;
        k.m(context, "context");
        com.honeyspace.ui.common.parser.a.u(i6, EternalContract.EXTRA_DEVICE_TYPE);
        k.m(deviceStatusSource, "deviceStatusSource");
        this.f19928a = context;
        this.f19929b = i6;
        this.f19930c = deviceStatusSource;
        j jVarG = k.G(new r9.b(8, this));
        this.f19931d = jVarG;
        this.f19932e = ((WindowBounds) jVarG.getValue()).isLandscape();
        int height = ((WindowBounds) jVarG.getValue()).getHeight();
        int width = ((WindowBounds) jVarG.getValue()).getWidth();
        if (i6 == 0) {
            throw null;
        }
        int i10 = i6 - 1;
        if (i10 == 0) {
            bVar = new b(width, context, height, 1);
        } else if (i10 == 1) {
            bVar = new e(context, width, height);
        } else if (i10 != 2) {
            if (i10 != 3) {
                throw new y();
            }
            bVar = new b(width, context, height, 1);
        } else {
            bVar = deviceStatusSource.isCoverState(z2) ? new b(width, context, height, 1) : new b(width, context, height, 0);
        }
        this.f19933f = bVar;
        if (i6 == 0) {
            throw null;
        }
        if (i10 == 0) {
            phoneIconStyleFactory = new PhoneIconStyleFactory(context);
        } else if (i10 == 1) {
            phoneIconStyleFactory = new TabletIconStyleFactory(context);
        } else if (i10 == 2) {
            phoneIconStyleFactory = deviceStatusSource.isCoverState(z2) ? new FoldFrontIconStyleFactory(context) : new FoldMainIconStyleFactory(context);
        } else {
            if (i10 != 3) {
                throw new y();
            }
            phoneIconStyleFactory = new FlipIconStyleFactory(context);
        }
        this.f19934g = phoneIconStyleFactory.getTextOrientation(context) == 1;
    }
}
