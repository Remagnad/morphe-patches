package lf;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16907e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f16908f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f16909g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f16910h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(Context context, WindowBounds windowBounds, Point point, int i6) {
        super(context, windowBounds);
        this.f16907e = i6;
        if (i6 != 1) {
            gi.k.m(context, "context");
            gi.k.m(windowBounds, "windowBounds");
            gi.k.m(point, "gridStyle");
            int i10 = point.y;
            boolean z2 = 1 <= i10 && i10 < 6;
            int i11 = this.f16894c;
            this.f16908f = z2 ? g(R.fraction.page_top_padding_height_ratio_fold_front_for_grid, i11) : 0;
            int i12 = point.y;
            this.f16909g = 1 <= i12 && i12 < 6 ? g(R.fraction.page_bottom_padding_height_ratio_fold_front_for_grid, i11) : 0;
            int i13 = point.x;
            this.f16910h = 1 <= i13 && i13 < 5 ? 0 : g(R.fraction.cell_gap_x_ratio_fold_front_for_grid, this.f16893b) / 2;
            return;
        }
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        gi.k.m(point, "gridStyle");
        super(context, windowBounds);
        int i14 = point.y;
        boolean z3 = 1 <= i14 && i14 < 6;
        int i15 = this.f16894c;
        this.f16908f = z3 ? g(R.fraction.page_bottom_padding_height_ratio_fold_main_for_grid, i15) : 0;
        int i16 = point.x;
        this.f16909g = 1 <= i16 && i16 < 6 ? g(R.fraction.cell_gap_x_ratio_fold_main_for_grid, this.f16893b) / 2 : 0;
        int i17 = point.y;
        this.f16910h = 1 <= i17 && i17 < 6 ? g(R.fraction.cell_gap_y_ratio_fold_main_for_grid, i15) / 2 : 0;
    }

    @Override // lf.b
    public final int a() {
        switch (this.f16907e) {
            case 0:
                return this.f16910h;
            default:
                return this.f16909g;
        }
    }

    @Override // lf.b
    public final int b() {
        switch (this.f16907e) {
            case 1:
                return this.f16910h;
            default:
                return 0;
        }
    }

    @Override // lf.b
    public final int c() {
        switch (this.f16907e) {
            case 0:
                return this.f16909g;
            default:
                return this.f16908f;
        }
    }

    @Override // lf.b
    public final int f() {
        switch (this.f16907e) {
            case 0:
                return this.f16908f;
            default:
                return 0;
        }
    }
}
