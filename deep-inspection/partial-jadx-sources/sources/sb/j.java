package sb;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.ui.common.FontScaleMapper;
import com.sec.android.app.launcher.R;
import gi.k;
import ha.c0;

/* JADX INFO: loaded from: classes2.dex */
public class j extends f {
    public final int A;
    public final mm.j B;
    public final int C;
    public final int D;
    public final mm.j E;
    public final mm.j F;
    public final mm.j G;
    public final int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int f22401x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final mm.j f22402y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final mm.j f22403z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(Context context, WindowBounds windowBounds) {
        super(context, windowBounds);
        k.m(context, "context");
        k.m(windowBounds, "windowBounds");
        int i6 = windowBounds.getScreenSizeIncludeCutout().x;
        this.w = i6;
        this.f22401x = windowBounds.getScreenSizeIncludeCutout().y;
        this.f22402y = k.G(new c0(windowBounds, 2));
        this.f22403z = k.G(new c0(windowBounds, 3));
        int iM = m(R.fraction.page_edit_button_gap_tablet, i6) / 2;
        this.A = iM;
        this.B = k.G(new i(this, 3));
        this.C = m(R.fraction.panel_side_margin_width_ratio_tablet, i6) - iM;
        this.D = (int) (FontScaleMapper.INSTANCE.getScaleValue(this.f22374a) * context.getResources().getDimensionPixelSize(R.dimen.page_edit_button_text_size_tablet));
        this.E = k.G(new i(this, 0));
        this.F = k.G(new i(this, 2));
        this.G = k.G(new i(this, 1));
    }

    @Override // sb.f
    public int b() {
        return this.f22401x;
    }

    @Override // sb.f
    public final int c() {
        return ((Number) this.f22402y.getValue()).intValue();
    }

    @Override // sb.f
    public final int d() {
        return this.A;
    }

    @Override // sb.f
    public final int e() {
        return ((Number) this.E.getValue()).intValue();
    }

    @Override // sb.f
    public final int f() {
        return ((Number) this.G.getValue()).intValue();
    }

    @Override // sb.f
    public final int g() {
        return ((Number) this.F.getValue()).intValue();
    }

    @Override // sb.f
    public final int h() {
        return this.D;
    }

    @Override // sb.f
    public final int j() {
        return ((Number) this.B.getValue()).intValue();
    }

    @Override // sb.f
    public final int k() {
        return this.C;
    }

    @Override // sb.f
    public final int l() {
        return ((Number) this.f22403z.getValue()).intValue();
    }

    @Override // sb.f
    public final int n() {
        return this.w;
    }
}
