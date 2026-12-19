package lf;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends r {

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public final int f16900r0;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public final int f16901s0;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public final int f16902t0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(Context context, WindowBounds windowBounds) {
        super(context, windowBounds);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        this.f16900r0 = P(R.fraction.workspace_page_side_padding_width_ratio_dex, this.f17004b);
        this.f16901s0 = P(R.fraction.workspace_page_top_padding_height_ratio_dex, this.f17006c);
        this.f16902t0 = P(R.fraction.workspace_page_indicator_height_ratio_dex, this.f17006c);
    }

    @Override // lf.r
    public final int C() {
        return this.f16902t0;
    }

    @Override // lf.r
    public final int S() {
        return 0;
    }

    @Override // lf.r
    public final int g() {
        return this.f16900r0;
    }

    @Override // lf.r
    public final int i() {
        return this.f16901s0;
    }
}
