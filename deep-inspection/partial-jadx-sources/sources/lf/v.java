package lf;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17064e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f17065f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f17066g;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(Context context, WindowBounds windowBounds, Point point, int i6) {
        super(context, windowBounds);
        this.f17064e = i6;
        if (i6 != 1) {
            gi.k.m(context, "context");
            gi.k.m(windowBounds, "windowBounds");
            gi.k.m(point, "gridStyle");
            int i10 = point.y;
            boolean z2 = 1 <= i10 && i10 < 6;
            int i11 = this.f16894c;
            this.f17065f = z2 ? g(R.fraction.page_top_padding_height_ratio_for_grid, i11) : 0;
            int i12 = point.y;
            this.f17066g = 1 <= i12 && i12 < 6 ? g(R.fraction.page_bottom_padding_height_ratio_for_grid, i11) : 0;
            return;
        }
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        gi.k.m(point, "gridStyle");
        super(context, windowBounds);
        int i13 = point.x;
        boolean z3 = 1 <= i13 && i13 < 10;
        int i14 = this.f16893b;
        this.f17065f = z3 ? g(R.fraction.cell_gap_x_ratio_tablet_for_grid, i14) / 2 : 0;
        int i15 = point.x;
        this.f17066g = 1 <= i15 && i15 < 10 ? 0 : g(R.fraction.page_side_padding_width_ratio_tablet_10x5, i14);
    }

    @Override // lf.b
    public final int a() {
        switch (this.f17064e) {
            case 1:
                return this.f17065f;
            default:
                return 0;
        }
    }

    @Override // lf.b
    public final int c() {
        switch (this.f17064e) {
            case 0:
                return this.f17066g;
            default:
                return 0;
        }
    }

    @Override // lf.b
    public final int d() {
        switch (this.f17064e) {
            case 1:
                return this.f17066g;
            default:
                return 0;
        }
    }

    @Override // lf.b
    public final int f() {
        switch (this.f17064e) {
            case 0:
                return this.f17065f;
            default:
                return 0;
        }
    }
}
