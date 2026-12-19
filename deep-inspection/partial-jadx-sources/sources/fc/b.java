package fc;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends l {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f10967i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f10968j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f10969k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final MutableStateFlow f10970l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final MutableStateFlow f10971m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final MutableStateFlow f10972n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final MutableStateFlow f10973o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f10974p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(Context context, WindowBounds windowBounds, boolean z2) {
        super(context, windowBounds);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        this.f10967i = z2;
        int i6 = windowBounds.getBaseScreenSize().x;
        this.f10968j = i6;
        int i10 = windowBounds.getBaseScreenSize().y;
        this.f10969k = i10;
        this.f10970l = StateFlowKt.MutableStateFlow(0);
        this.f10971m = StateFlowKt.MutableStateFlow(Integer.valueOf(z2 ? 0 : f(R.fraction.hotseat_page_side_padding_width_ratio_fold_main, i6)));
        this.f10972n = StateFlowKt.MutableStateFlow(Integer.valueOf(z2 ? 0 : f(R.fraction.hotseat_page_side_padding_width_ratio_fold_main, i6)));
        this.f10973o = StateFlowKt.MutableStateFlow(Integer.valueOf(z2 ? 0 : windowBounds.getInsets().bottom));
        this.f10974p = f(R.fraction.workspace_margin_bottom_fold_main, i10);
    }

    @Override // fc.l
    public final int a() {
        return this.f10969k;
    }

    @Override // fc.l
    public final MutableStateFlow b() {
        return this.f10973o;
    }

    @Override // fc.l
    public final MutableStateFlow c() {
        return this.f10971m;
    }

    @Override // fc.l
    public final MutableStateFlow d() {
        return this.f10972n;
    }

    @Override // fc.l
    public final MutableStateFlow e() {
        return this.f10970l;
    }

    @Override // fc.l
    public final int g() {
        return this.f10968j;
    }

    @Override // fc.l
    public final int h() {
        return this.f10974p;
    }

    @Override // fc.l
    public final void i(int i6) {
        int i10 = this.f10968j;
        boolean z2 = this.f10967i;
        this.f10971m.setValue(Integer.valueOf(z2 ? 0 : f(R.fraction.hotseat_page_side_padding_width_ratio_fold_main, i10)));
        this.f10972n.setValue(Integer.valueOf(z2 ? 0 : f(R.fraction.hotseat_page_side_padding_width_ratio_fold_main, i10)));
    }
}
