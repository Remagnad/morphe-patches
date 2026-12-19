package lf;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f16961e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(Context context, WindowBounds windowBounds, Point point) {
        super(context, windowBounds);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        gi.k.m(point, "gridStyle");
        int i6 = point.y;
        this.f16961e = 1 <= i6 && i6 < 6 ? g(R.fraction.page_bottom_padding_height_ratio_fold_sync_for_grid, this.f16894c) : 0;
    }

    @Override // lf.b
    public final int c() {
        return this.f16961e;
    }
}
