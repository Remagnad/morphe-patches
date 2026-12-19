package vd;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;
import gi.k;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends d {
    public final MutableStateFlow A;
    public final int B;
    public final int C;
    public final MutableStateFlow D;
    public final MutableStateFlow E;
    public final MutableStateFlow F;
    public final MutableStateFlow G;
    public final MutableStateFlow H;
    public final MutableStateFlow I;
    public final int J;
    public final int K;
    public final int L;
    public final int M;
    public final MutableStateFlow N;
    public final MutableStateFlow O;
    public final MutableStateFlow P;
    public final MutableStateFlow Q;
    public final int R;
    public final int S;
    public final MutableStateFlow T;
    public final int U;
    public final int V;
    public final int W;
    public int X;
    public final int Y;
    public int Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final MutableStateFlow f24467a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final int f24468b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public final int f24469c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final int f24470d0;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final td.a f24471u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final MutableStateFlow f24472v;
    public final MutableStateFlow w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final MutableStateFlow f24473x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final MutableStateFlow f24474y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final MutableStateFlow f24475z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(Context context, WindowBounds windowBounds, td.a aVar) {
        super(context, windowBounds);
        k.m(context, "context");
        k.m(windowBounds, "windowBounds");
        k.m(aVar, "marqueeLogic");
        this.f24471u = aVar;
        this.f24472v = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.left_contextual_button_width, U())));
        this.w = StateFlowKt.MutableStateFlow(0);
        this.f24473x = StateFlowKt.MutableStateFlow(0);
        this.f24474y = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.all_apps_button_margin_start, U())));
        this.f24475z = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.all_apps_button_margin_start, U())));
        this.A = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.all_apps_button_width, U())));
        this.B = e(R.fraction.taskbar_margin_start, U());
        this.C = e(R.fraction.taskbar_margin_end, U());
        this.D = StateFlowKt.MutableStateFlow(0);
        this.E = StateFlowKt.MutableStateFlow(0);
        this.F = StateFlowKt.MutableStateFlow(0);
        this.G = StateFlowKt.MutableStateFlow(0);
        this.H = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.navigation_button_margin_start, U())));
        this.I = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.navigation_button_margin_end, U())));
        this.J = e(R.fraction.navigation_button_width, U());
        this.K = e(R.fraction.navigation_button_width, U());
        this.L = e(R.fraction.navigation_button_width_tablet_docked, U());
        this.M = e(R.fraction.navigation_button_margin_start_tablet_docked, U());
        this.N = StateFlowKt.MutableStateFlow(0);
        this.O = StateFlowKt.MutableStateFlow(0);
        this.P = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.right_contextual_button_margin_start, U())));
        this.Q = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.right_contextual_button_width, U())));
        this.R = e(R.fraction.divider_margin_horizontal, U());
        this.S = e(R.fraction.divider_width, U());
        this.T = StateFlowKt.MutableStateFlow(-1);
        this.U = e(R.fraction.icon_default_width, U());
        e(R.fraction.icon_default_width_gesture, U());
        this.V = e(R.fraction.icon_width_ratio, U());
        e(R.fraction.icon_width_ratio_gesture, U());
        this.W = d(R.dimen.icon_max_width);
        d(R.dimen.icon_max_width_gesture);
        d(R.dimen.icon_max_width_gesture_hint);
        d(R.dimen.icon_max_width_gesture_hint_docked);
        this.Y = d(R.dimen.icon_max_padding);
        e(R.fraction.icon_region_width, U());
        this.f24467a0 = StateFlowKt.MutableStateFlow(-1);
        this.f24468b0 = e(R.fraction.navbar_bottom_gesture_ratio, U());
        this.f24469c0 = e(R.fraction.navbar_side_and_bottom_gesture_ratio, U());
        this.f24470d0 = e(R.fraction.navbar_gesture_gap_ratio, U());
        e(R.fraction.navbar_gesture_space_ratio, U());
    }

    @Override // vd.d
    public final int A() {
        return this.Z;
    }

    @Override // vd.d
    public final MutableStateFlow B() {
        return this.f24472v;
    }

    @Override // vd.d
    public final int C() {
        return this.f24468b0;
    }

    @Override // vd.d
    public final int D() {
        return this.f24470d0;
    }

    @Override // vd.d
    public final int E() {
        return this.f24469c0;
    }

    @Override // vd.d
    public final int F() {
        return this.M;
    }

    @Override // vd.d
    public final MutableStateFlow G() {
        return this.O;
    }

    @Override // vd.d
    public final MutableStateFlow H() {
        return this.N;
    }

    @Override // vd.d
    public final int I() {
        return 0;
    }

    @Override // vd.d
    public final int J() {
        return this.J;
    }

    @Override // vd.d
    public final int K() {
        return this.K;
    }

    @Override // vd.d
    public final int L() {
        return this.L;
    }

    @Override // vd.d
    public final MutableStateFlow M() {
        return this.P;
    }

    @Override // vd.d
    public final MutableStateFlow N() {
        return this.Q;
    }

    @Override // vd.d
    public final int O() {
        return this.C;
    }

    @Override // vd.d
    public final int P() {
        return this.B;
    }

    @Override // vd.d
    public final MutableStateFlow Q() {
        return this.G;
    }

    @Override // vd.d
    public final MutableStateFlow R() {
        return this.D;
    }

    @Override // vd.d
    public final MutableStateFlow S() {
        return this.E;
    }

    @Override // vd.d
    public final MutableStateFlow T() {
        return this.F;
    }

    @Override // vd.d
    public final void V(int i6, boolean z2, boolean z3, boolean z9, int i10, boolean z10, boolean z11) {
        this.X = Math.min(((8 - i6) * this.V) + this.U, this.W);
        int iIntValue = (((Number) this.H.getValue()).intValue() + this.J) * 3;
        if (i6 != 0) {
            int iU = (U() - (((Number) this.Q.getValue()).intValue() + (((Number) this.P.getValue()).intValue() + (((this.R * 2) + ((((this.X * i6) + ((((Number) this.A.getValue()).intValue() + (((Number) this.f24474y.getValue()).intValue() + ((Number) this.f24472v.getValue()).intValue())) + this.B)) + this.C) + this.S)) + iIntValue)))) / (i6 * 2);
            int i11 = this.Y;
            if (iU > i11) {
                iU = i11;
            }
            this.Z = (iU * 2) + this.X;
        }
    }

    @Override // vd.d
    public final void W(boolean z2, boolean z3, boolean z9, boolean z10) {
        td.a aVar = this.f24471u;
        int iA = 0;
        this.D.setValue(Integer.valueOf((!z2 || z9) ? 0 : aVar.a()));
        this.F.setValue(Integer.valueOf((z9 || z2) ? 0 : aVar.b()));
        this.N.setValue(Integer.valueOf((z2 || z9) ? 0 : aVar.b()));
        if (!z2 && !z9) {
            iA = aVar.a();
        }
        this.O.setValue(Integer.valueOf(iA));
    }

    @Override // vd.d
    public final void Y() {
    }

    @Override // vd.d
    public final MutableStateFlow n() {
        return this.f24473x;
    }

    @Override // vd.d
    public final MutableStateFlow p() {
        return this.f24475z;
    }

    @Override // vd.d
    public final MutableStateFlow s() {
        return this.f24474y;
    }

    @Override // vd.d
    public final MutableStateFlow t() {
        return this.w;
    }

    @Override // vd.d
    public final MutableStateFlow u() {
        return this.A;
    }

    @Override // vd.d
    public final MutableStateFlow v() {
        return this.f24467a0;
    }

    @Override // vd.d
    public final int w() {
        return this.R;
    }

    @Override // vd.d
    public final int x() {
        return this.S;
    }

    @Override // vd.d
    public final int z() {
        return this.X;
    }
}
