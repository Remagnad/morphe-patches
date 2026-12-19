package fc;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends l {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f10960i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f10961j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final MutableStateFlow f10962k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final MutableStateFlow f10963l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final MutableStateFlow f10964m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final MutableStateFlow f10965n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f10966o;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(Context context, WindowBounds windowBounds, int i6) {
        super(context, windowBounds);
        if (i6 != 1) {
            gi.k.m(context, "context");
            gi.k.m(windowBounds, "windowBounds");
            this.f10960i = windowBounds.getBaseScreenSize().x;
            this.f10961j = windowBounds.getBaseScreenSize().y;
            this.f10962k = StateFlowKt.MutableStateFlow(0);
            int iF = f(R.fraction.hotseat_page_side_padding_width_ratio_fold_front, g());
            int i10 = this.f10998d;
            int i11 = this.f10997c;
            boolean z2 = this.f10996b;
            this.f10963l = StateFlowKt.MutableStateFlow(Integer.valueOf(iF + (z2 ? -i10 : i11)));
            this.f10964m = StateFlowKt.MutableStateFlow(Integer.valueOf(f(R.fraction.hotseat_page_side_padding_width_ratio_fold_front, g()) + (z2 ? i10 : -i11)));
            this.f10965n = StateFlowKt.MutableStateFlow(Integer.valueOf(windowBounds.getInsets().bottom));
            this.f10966o = f(R.fraction.workspace_margin_bottom, a());
            return;
        }
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        super(context, windowBounds);
        this.f10960i = windowBounds.getBaseScreenSize().x;
        this.f10961j = windowBounds.getBaseScreenSize().y;
        this.f10962k = StateFlowKt.MutableStateFlow(0);
        int iF2 = f(R.fraction.hotseat_page_side_padding_width_ratio, g());
        int i12 = this.f10998d;
        int i13 = this.f10997c;
        boolean z3 = this.f10996b;
        this.f10963l = StateFlowKt.MutableStateFlow(Integer.valueOf(iF2 + (z3 ? -i12 : i13)));
        this.f10964m = StateFlowKt.MutableStateFlow(Integer.valueOf(f(R.fraction.hotseat_page_side_padding_width_ratio, g()) + (z3 ? i12 : -i13)));
        this.f10965n = StateFlowKt.MutableStateFlow(Integer.valueOf(windowBounds.getInsets().bottom));
        this.f10966o = f(R.fraction.workspace_margin_bottom, a());
    }

    @Override // fc.l
    public final int a() {
        return this.f10961j;
    }

    @Override // fc.l
    public final MutableStateFlow b() {
        return this.f10965n;
    }

    @Override // fc.l
    public final MutableStateFlow c() {
        return this.f10963l;
    }

    @Override // fc.l
    public final MutableStateFlow d() {
        return this.f10964m;
    }

    @Override // fc.l
    public final MutableStateFlow e() {
        return this.f10962k;
    }

    @Override // fc.l
    public final int g() {
        return this.f10960i;
    }

    @Override // fc.l
    public final int h() {
        return this.f10966o;
    }
}
