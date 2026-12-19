package lf;

import android.graphics.Point;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f17054e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u f17055h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ t(u uVar, int i6) {
        super(0);
        this.f17054e = i6;
        this.f17055h = uVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int i6 = this.f17054e;
        u uVar = this.f17055h;
        switch (i6) {
            case 0:
                return Integer.valueOf(uVar.P(R.fraction.page_bottom_padding_height_ratio_new_dex, uVar.f17057c1) + ((Number) uVar.f17022k0.getValue()).intValue() + uVar.h1);
            case 1:
                return Integer.valueOf(uVar.P(R.fraction.hotseat_bar_height_ratio_new_dex, uVar.f17057c1));
            default:
                return Integer.valueOf(uVar.T() + uVar.f17056b1);
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        switch (this.f17054e) {
            case 0:
                return mo181invoke();
            case 1:
                return mo181invoke();
            case 2:
                u uVar = this.f17055h;
                return new Point((uVar.f17082u0 - uVar.L0) - uVar.h(), (uVar.f17057c1 - uVar.f()) - uVar.f17060f1);
            default:
                return mo181invoke();
        }
    }
}
