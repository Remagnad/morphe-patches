package lf;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public class w extends r {

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public final int f17067r0;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public final int f17068s0;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public final int f17069t0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(Context context, WindowBounds windowBounds) {
        super(context, windowBounds);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        this.f17067r0 = P(R.fraction.indicator_area_height_ratio, j());
        this.f17068s0 = P(R.fraction.page_side_padding_width_ratio, Q());
        this.f17069t0 = P(R.fraction.page_top_padding_height_ratio, j());
    }

    @Override // lf.r
    public int C() {
        return this.f17067r0;
    }

    @Override // lf.r
    public int g() {
        return this.f17068s0;
    }

    @Override // lf.r
    public int i() {
        return this.f17069t0;
    }
}
