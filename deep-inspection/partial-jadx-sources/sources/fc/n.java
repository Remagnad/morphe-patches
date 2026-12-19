package fc;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends l {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f11012i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f11013j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f11014k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f11015l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final MutableStateFlow f11016m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final MutableStateFlow f11017n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final MutableStateFlow f11018o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final MutableStateFlow f11019p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f11020q;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n(Context context, WindowBounds windowBounds, int i6, boolean z2, boolean z3) {
        super(context, windowBounds);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        this.f11012i = z2;
        this.f11013j = z3;
        int i10 = windowBounds.getScreenSizeIncludeCutout().y;
        this.f11014k = i10;
        this.f11015l = windowBounds.getScreenSizeIncludeCutout().x;
        int i11 = windowBounds.getInsets().left;
        int i12 = windowBounds.getInsets().right;
        this.f11016m = StateFlowKt.MutableStateFlow(Integer.valueOf(j(i6)));
        this.f11017n = StateFlowKt.MutableStateFlow(Integer.valueOf(k(i6)));
        this.f11018o = StateFlowKt.MutableStateFlow(Integer.valueOf((z3 || !z2) ? f(R.fraction.hotseat_padding_top_tablet, i10) : 0));
        this.f11019p = StateFlowKt.MutableStateFlow(Integer.valueOf(z2 ? 0 : windowBounds.getInsets().bottom));
        this.f11020q = f(R.fraction.workspace_margin_bottom_tablet, i10);
    }

    @Override // fc.l
    public final int a() {
        return this.f11014k;
    }

    @Override // fc.l
    public final MutableStateFlow b() {
        return this.f11019p;
    }

    @Override // fc.l
    public final MutableStateFlow c() {
        return this.f11016m;
    }

    @Override // fc.l
    public final MutableStateFlow d() {
        return this.f11017n;
    }

    @Override // fc.l
    public final MutableStateFlow e() {
        return this.f11018o;
    }

    @Override // fc.l
    public final int g() {
        return this.f11015l;
    }

    @Override // fc.l
    public final int h() {
        return this.f11020q;
    }

    @Override // fc.l
    public final void i(int i6) {
        this.f11016m.setValue(Integer.valueOf(j(i6)));
        this.f11017n.setValue(Integer.valueOf(k(i6)));
    }

    public final int j(int i6) {
        boolean z2 = this.f11013j;
        int i10 = 0;
        boolean z3 = this.f11012i;
        if ((!z2 && z3) || z3) {
            return 0;
        }
        int i11 = this.f11015l;
        int iF = f(R.fraction.hotseat_page_side_padding_width_ratio_tablet, i11);
        int iF2 = f(R.fraction.panel_layout_side_padding_for_tablet, i11);
        if (i6 <= 6) {
            i10 = iF2;
        } else if (i6 < 10) {
            i10 = ((4 - (i6 - 6)) * iF2) / 4;
        }
        return i10 + iF;
    }

    public final int k(int i6) {
        boolean z2 = this.f11013j;
        int i10 = 0;
        boolean z3 = this.f11012i;
        if ((!z2 && z3) || z3) {
            return 0;
        }
        int i11 = this.f11015l;
        int iF = f(R.fraction.hotseat_page_side_padding_width_ratio_tablet, i11);
        int iF2 = f(R.fraction.panel_layout_side_padding_for_tablet, i11);
        if (i6 <= 6) {
            i10 = iF2;
        } else if (i6 < 10) {
            i10 = ((4 - (i6 - 6)) * iF2) / 4;
        }
        return i10 + iF;
    }
}
