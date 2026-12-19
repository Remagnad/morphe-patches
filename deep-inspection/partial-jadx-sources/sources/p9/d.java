package p9;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.samsung.android.lib.episode.EternalContract;
import com.sec.android.app.launcher.R;
import g1.y;
import gi.k;
import mm.j;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f19908a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f19909b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f19910c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public c f19911d;

    /* JADX WARN: Code duplicated, block: B:21:0x0088  */
    public d(Context context, int i6, DeviceStatusSource deviceStatusSource) {
        c eVar;
        k.m(context, "context");
        com.honeyspace.ui.common.parser.a.u(i6, EternalContract.EXTRA_DEVICE_TYPE);
        k.m(deviceStatusSource, "deviceStatusSource");
        this.f19908a = context;
        j jVarG = k.G(new y(29, this));
        this.f19909b = ((WindowBounds) jVarG.getValue()).getHeight();
        this.f19910c = ((WindowBounds) jVarG.getValue()).getWidth();
        ((WindowBounds) jVarG.getValue()).getInsets();
        if (i6 == 0) {
            throw null;
        }
        int i10 = i6 - 1;
        if (i10 == 0) {
            eVar = new e(context, this.f19910c, this.f19909b);
        } else if (i10 == 1) {
            eVar = new a(this.f19910c, context, this.f19909b, 1);
        } else if (i10 == 2) {
            eVar = DeviceStatusSource.DefaultImpls.isCoverState$default(deviceStatusSource, false, 1, null) ? new e(context, this.f19910c, this.f19909b) : new b(context, this.f19910c, this.f19909b);
        } else if (i10 == 3) {
            eVar = new e(context, this.f19910c, this.f19909b);
        } else {
            if (i10 != 4) {
                throw new androidx.fragment.app.y();
            }
            eVar = new a(this.f19910c, context, this.f19909b, 0);
        }
        this.f19911d = eVar;
        if (i6 == 5) {
            this.f19910c = context.getResources().getDimensionPixelOffset(R.dimen.dex_popup_width);
            this.f19909b = context.getResources().getDimensionPixelOffset(R.dimen.dex_popup_height);
            int dimensionPixelOffset = context.getResources().getDimensionPixelOffset(R.dimen.dex_popup_margin_bottom);
            int i11 = this.f19909b;
            int i12 = i11 - (dimensionPixelOffset * 2);
            if (i12 < i11) {
                this.f19909b = i12;
            }
            this.f19911d = new a(this.f19910c, context, this.f19909b, 0);
        }
    }
}
