package lf;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.sec.android.app.launcher.R;
import f9.y1;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends z {

    /* JADX INFO: renamed from: b1, reason: collision with root package name */
    public final int f17056b1;

    /* JADX INFO: renamed from: c1, reason: collision with root package name */
    public final int f17057c1;

    /* JADX INFO: renamed from: d1, reason: collision with root package name */
    public final mm.j f17058d1;

    /* JADX INFO: renamed from: e1, reason: collision with root package name */
    public final mm.j f17059e1;

    /* JADX INFO: renamed from: f1, reason: collision with root package name */
    public final int f17060f1;

    /* JADX INFO: renamed from: g1, reason: collision with root package name */
    public final mm.j f17061g1;
    public final int h1;

    /* JADX INFO: renamed from: i1, reason: collision with root package name */
    public final mm.j f17062i1;

    /* JADX INFO: renamed from: j1, reason: collision with root package name */
    public final mm.j f17063j1;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(Context context, WindowBounds windowBounds, TaskbarUtil taskbarUtil) {
        super(context, windowBounds);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        gi.k.m(taskbarUtil, "taskbarUtil");
        int taskbarHeight = taskbarUtil.getTaskbarHeight(context);
        this.f17056b1 = taskbarHeight;
        int height = windowBounds.getHeight() - taskbarHeight;
        this.f17057c1 = height;
        this.f17058d1 = gi.k.G(new t(this, 3));
        this.f17059e1 = gi.k.G(y1.H);
        this.f17060f1 = P(R.fraction.page_top_padding_height_ratio_nex_dex, height);
        this.f17061g1 = gi.k.G(new t(this, 0));
        this.h1 = P(R.fraction.indicator_area_height_ratio_new_dex, height);
        this.f17062i1 = gi.k.G(new t(this, 1));
        this.f17063j1 = gi.k.G(new t(this, 2));
    }

    @Override // lf.z, lf.r
    public final int A() {
        return ((Number) this.f17062i1.getValue()).intValue();
    }

    @Override // lf.z, lf.w, lf.r
    public final int C() {
        return this.h1;
    }

    @Override // lf.r
    public final Point R() {
        return (Point) this.f17063j1.getValue();
    }

    @Override // lf.r
    public final int S() {
        return ((Number) this.f17058d1.getValue()).intValue();
    }

    @Override // lf.z, lf.r
    public final int T() {
        return ((Number) this.f17059e1.getValue()).intValue();
    }

    @Override // lf.z, lf.r
    public final int f() {
        return ((Number) this.f17061g1.getValue()).intValue();
    }

    @Override // lf.z, lf.w, lf.r
    public final int i() {
        return this.f17060f1;
    }

    @Override // lf.z, lf.r
    public final int j() {
        return this.f17057c1;
    }
}
