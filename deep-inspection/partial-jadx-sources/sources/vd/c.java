package vd;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.ui.common.util.ResourceUtil;
import com.sec.android.app.launcher.R;
import gi.k;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends d {
    public final MutableStateFlow A;
    public int B;
    public int C;
    public final MutableStateFlow D;
    public final MutableStateFlow E;
    public final MutableStateFlow F;
    public final MutableStateFlow G;
    public final MutableStateFlow H;
    public final MutableStateFlow I;
    public int J;
    public int K;
    public int L;
    public int M;
    public int N;
    public final MutableStateFlow O;
    public final MutableStateFlow P;
    public final MutableStateFlow Q;
    public final MutableStateFlow R;
    public int S;
    public int T;
    public int U;
    public int V;
    public int W;
    public int X;
    public int Y;
    public int Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public int f24502a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public int f24503b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public int f24504c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final int f24505d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public int f24506e0;
    public int f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public int f24507g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public int f24508h0;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final td.a f24509u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final MutableStateFlow f24510v;
    public final MutableStateFlow w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final MutableStateFlow f24511x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final MutableStateFlow f24512y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final MutableStateFlow f24513z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(Context context, WindowBounds windowBounds, td.a aVar) {
        super(context, windowBounds);
        k.m(context, "context");
        k.m(windowBounds, "windowBounds");
        k.m(aVar, "marqueeLogic");
        this.f24509u = aVar;
        this.f24510v = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.left_contextual_button_width, U())));
        this.w = StateFlowKt.MutableStateFlow(0);
        this.f24511x = StateFlowKt.MutableStateFlow(0);
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.all_apps_button_margin_start, U())));
        this.f24512y = MutableStateFlow;
        MutableStateFlow MutableStateFlow2 = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.taskbar_margin_start, U())));
        this.f24513z = MutableStateFlow2;
        this.A = StateFlowKt.MutableStateFlow(Integer.valueOf(((Number) MutableStateFlow2.getValue()).intValue() + ((Number) MutableStateFlow.getValue()).intValue() + d(R.dimen.task_bar_all_apps_button_width)));
        this.C = e(R.fraction.taskbar_margin_end, U());
        this.D = StateFlowKt.MutableStateFlow(0);
        this.E = StateFlowKt.MutableStateFlow(0);
        this.F = StateFlowKt.MutableStateFlow(0);
        this.G = StateFlowKt.MutableStateFlow(0);
        this.H = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.se_taskbar_navigation_button_margin_start, U())));
        this.I = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.se_taskbar_navigation_button_margin_end, U())));
        this.J = e(R.fraction.se_taskbar_navigation_button_size, U());
        this.K = e(R.fraction.se_taskbar_navigation_button_size_wide, U());
        this.L = e(R.fraction.se_taskbar_navigation_button_padding, U());
        this.M = e(R.fraction.navigation_button_width_tablet_docked, U());
        this.N = e(R.fraction.navigation_button_margin_start_tablet_docked, U());
        this.O = StateFlowKt.MutableStateFlow(0);
        this.P = StateFlowKt.MutableStateFlow(0);
        this.Q = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.right_contextual_button_margin_start, U())));
        this.R = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.right_contextual_button_width, U())));
        this.S = e(R.fraction.divider_margin_horizontal, U());
        this.T = e(R.fraction.divider_width, U());
        this.U = e(R.fraction.icon_default_width, U());
        this.V = e(R.fraction.icon_default_width_gesture, U());
        this.W = e(R.fraction.icon_width_ratio, U());
        this.X = e(R.fraction.icon_width_ratio_gesture, U());
        this.Y = d(R.dimen.icon_max_width);
        this.Z = d(R.dimen.icon_max_width_gesture);
        this.f24502a0 = d(R.dimen.icon_max_width_gesture_hint);
        d(R.dimen.icon_max_width_gesture_hint_docked);
        this.f24505d0 = d(R.dimen.icon_max_padding);
        e(R.fraction.icon_region_width, U());
        e(R.fraction.hotseat_height_ratio_fold, y());
        ResourceUtil.INSTANCE.getNavbarSize(false);
        e(R.fraction.hotseat_page_side_padding_width_ratio_fold_main, U());
        this.f0 = e(R.fraction.navbar_bottom_gesture_ratio, U());
        this.f24507g0 = e(R.fraction.navbar_side_and_bottom_gesture_ratio, U());
        this.f24508h0 = e(R.fraction.navbar_gesture_gap_ratio, U());
        e(R.fraction.navbar_gesture_space_ratio, U());
    }

    @Override // vd.d
    public final int A() {
        return this.f24506e0;
    }

    @Override // vd.d
    public final MutableStateFlow B() {
        return this.f24510v;
    }

    @Override // vd.d
    public final int C() {
        return this.f0;
    }

    @Override // vd.d
    public final int D() {
        return this.f24508h0;
    }

    @Override // vd.d
    public final int E() {
        return this.f24507g0;
    }

    @Override // vd.d
    public final int F() {
        return this.N;
    }

    @Override // vd.d
    public final MutableStateFlow G() {
        return this.P;
    }

    @Override // vd.d
    public final MutableStateFlow H() {
        return this.O;
    }

    @Override // vd.d
    public final int I() {
        return this.L;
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
        return this.M;
    }

    @Override // vd.d
    public final MutableStateFlow M() {
        return this.Q;
    }

    @Override // vd.d
    public final MutableStateFlow N() {
        return this.R;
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
        int iMin;
        int i11;
        int iIntValue = 0;
        W(z2, z3, z9, false);
        MutableStateFlow mutableStateFlow = this.A;
        if (z9) {
            int i12 = ((8 - i6) * this.f24519n) + this.f24516k;
            int i13 = this.f24518m;
            if (i12 < i13 || i12 > (i13 = this.f24517l)) {
                i12 = i13;
            }
            this.f24503b0 = i12;
        } else {
            if (z2) {
                iMin = Math.min(((8 - i6) * this.X) + this.V, z3 ? this.f24502a0 : this.Z);
            } else {
                iMin = Math.min(((8 - i6) * this.W) + this.U, this.Y);
            }
            this.f24503b0 = iMin;
            if (!z2) {
                iIntValue = (((Number) this.H.getValue()).intValue() + (i10 == 0 ? this.J : this.K)) * 3;
            }
            if (i6 != 0) {
                int iU = (U() - (((Number) this.R.getValue()).intValue() + (((Number) this.Q.getValue()).intValue() + (((this.S * 2) + ((((this.f24503b0 * i6) + ((((Number) mutableStateFlow.getValue()).intValue() + ((Number) this.f24510v.getValue()).intValue()) + this.B)) + this.C) + this.T)) + iIntValue)))) / (i6 * 2);
                int i14 = this.f24505d0;
                if (iU > i14) {
                    iU = i14;
                }
                this.f24504c0 = iU;
            }
        }
        MutableStateFlow mutableStateFlow2 = this.f24513z;
        MutableStateFlow mutableStateFlow3 = this.f24512y;
        if (z9) {
            WindowBounds windowBounds = this.f24514i;
            mutableStateFlow3.setValue(Integer.valueOf(e(R.fraction.floating_taskbar_apps_button_start_margin_fold, windowBounds.getWidth())));
            mutableStateFlow2.setValue(Integer.valueOf(e(R.fraction.floating_taskbar_apps_button_end_margin_fold, windowBounds.getWidth())));
            mutableStateFlow.setValue(Integer.valueOf(((Number) mutableStateFlow2.getValue()).intValue() + ((Number) mutableStateFlow3.getValue()).intValue() + e(R.fraction.floating_taskbar_apps_button_size_by_icon_fold, this.f24503b0)));
        } else {
            mutableStateFlow3.setValue(Integer.valueOf(e(R.fraction.all_apps_button_margin_start, U())));
            mutableStateFlow2.setValue(Integer.valueOf(e(R.fraction.taskbar_margin_start, U())));
            mutableStateFlow.setValue(Integer.valueOf(((Number) mutableStateFlow2.getValue()).intValue() + ((Number) mutableStateFlow3.getValue()).intValue() + d(R.dimen.task_bar_all_apps_button_width)));
        }
        int i15 = this.f24503b0;
        if (z9) {
            i11 = i6 < 8 ? this.f24521p : this.f24520o;
            int iIntValue2 = ((Number) mutableStateFlow.getValue()).intValue();
            ((Number) this.D.getValue()).intValue();
            int i16 = this.f24503b0;
            int i17 = ((i16 + i11) * i6) + iIntValue2;
            int i18 = this.f24523r;
            if (i17 > i18) {
                i11 = ((i18 - iIntValue2) - (i16 * i6)) / i6;
            }
        } else {
            i11 = this.f24504c0 * 2;
        }
        this.f24506e0 = i15 + i11;
        this.f24524s.setValue(Integer.valueOf(z9 ? Math.max(e(R.fraction.floating_taskbar_carrier_height_by_icon_fold, this.f24503b0), this.f24522q) : -1));
        this.f24515j.setValue(Integer.valueOf(z9 ? e(R.fraction.floating_taskbar_carrier_height_by_icon_fold, this.f24503b0) : -1));
    }

    @Override // vd.d
    public final void W(boolean z2, boolean z3, boolean z9, boolean z10) {
        int iA;
        td.a aVar = this.f24509u;
        int iA2 = 0;
        if (z2 && z9) {
            iA = e(R.fraction.floating_taskbar_carrier_margin_end_fold, this.f24514i.getWidth());
        } else {
            iA = (!z2 || z9) ? 0 : aVar.a();
        }
        this.D.setValue(Integer.valueOf(iA));
        this.G.setValue(Integer.valueOf((z2 && z3 && !z9) ? d(R.dimen.navbar_gesture_handle_height) : 0));
        this.F.setValue(Integer.valueOf((z9 || z2) ? 0 : aVar.b()));
        this.O.setValue(Integer.valueOf((z2 || z9) ? 0 : aVar.b()));
        if (!z2 && !z9) {
            iA2 = aVar.a();
        }
        this.P.setValue(Integer.valueOf(iA2));
    }

    @Override // vd.d
    public final void Y() {
        this.f24510v.setValue(Integer.valueOf(e(R.fraction.left_contextual_button_width, U())));
        Integer numValueOf = Integer.valueOf(e(R.fraction.all_apps_button_margin_start, U()));
        MutableStateFlow mutableStateFlow = this.f24512y;
        mutableStateFlow.setValue(numValueOf);
        Integer numValueOf2 = Integer.valueOf(e(R.fraction.taskbar_margin_start, U()));
        MutableStateFlow mutableStateFlow2 = this.f24513z;
        mutableStateFlow2.setValue(numValueOf2);
        this.A.setValue(Integer.valueOf(((Number) mutableStateFlow2.getValue()).intValue() + ((Number) mutableStateFlow.getValue()).intValue() + d(R.dimen.task_bar_all_apps_button_width)));
        this.B = 0;
        this.C = e(R.fraction.taskbar_margin_end, U());
        this.H.setValue(Integer.valueOf(e(R.fraction.se_taskbar_navigation_button_margin_start, U())));
        this.I.setValue(Integer.valueOf(e(R.fraction.se_taskbar_navigation_button_margin_end, U())));
        this.J = e(R.fraction.se_taskbar_navigation_button_size, U());
        this.K = e(R.fraction.se_taskbar_navigation_button_size_wide, U());
        this.L = e(R.fraction.se_taskbar_navigation_button_padding, U());
        this.M = e(R.fraction.navigation_button_width_tablet_docked, U());
        this.N = e(R.fraction.navigation_button_margin_start_tablet_docked, U());
        this.Q.setValue(Integer.valueOf(e(R.fraction.right_contextual_button_margin_start, U())));
        this.R.setValue(Integer.valueOf(e(R.fraction.right_contextual_button_width, U())));
        this.S = e(R.fraction.divider_margin_horizontal, U());
        this.T = e(R.fraction.divider_width, U());
        this.U = e(R.fraction.icon_default_width, U());
        this.Y = d(R.dimen.icon_max_width);
        this.Z = d(R.dimen.icon_max_width_gesture);
        this.f24502a0 = d(R.dimen.icon_max_width_gesture_hint);
        this.V = e(R.fraction.icon_default_width_gesture, U());
        this.W = e(R.fraction.icon_width_ratio, U());
        this.X = e(R.fraction.icon_width_ratio_gesture, U());
        e(R.fraction.icon_region_width, U());
        e(R.fraction.hotseat_height_ratio_fold, y());
        ResourceUtil.INSTANCE.getNavbarSize(false);
        e(R.fraction.hotseat_page_side_padding_width_ratio_fold_main, U());
        this.f0 = e(R.fraction.navbar_bottom_gesture_ratio, U());
        this.f24507g0 = e(R.fraction.navbar_side_and_bottom_gesture_ratio, U());
        this.f24508h0 = e(R.fraction.navbar_gesture_gap_ratio, U());
        e(R.fraction.navbar_gesture_space_ratio, U());
        WindowBounds windowBounds = this.f24514i;
        this.f24516k = e(R.fraction.floating_taskbar_app_icon_size_fold, windowBounds.getWidth());
        this.f24517l = e(R.fraction.floating_taskbar_app_icon_size_max_fold, windowBounds.getWidth());
        this.f24518m = e(R.fraction.floating_taskbar_app_icon_size_min_fold, windowBounds.getWidth());
        this.f24519n = e(R.fraction.floating_taskbar_app_icon_size_ratio_fold, windowBounds.getWidth());
        this.f24520o = e(R.fraction.floating_taskbar_app_icon_padding_fold, windowBounds.getWidth());
        this.f24521p = e(R.fraction.floating_taskbar_app_icon_padding_fold_small_count, windowBounds.getWidth());
        this.f24522q = e(R.fraction.floating_taskbar_carrier_height_min_by_height_fold, windowBounds.getHeight());
        this.f24523r = e(R.fraction.floating_taskbar_carrier_width_max_by_width_fold, windowBounds.getWidth());
    }

    @Override // vd.d
    public final MutableStateFlow n() {
        return this.f24511x;
    }

    @Override // vd.d
    public final MutableStateFlow p() {
        return this.f24513z;
    }

    @Override // vd.d
    public final MutableStateFlow s() {
        return this.f24512y;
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
    public final int w() {
        return this.S;
    }

    @Override // vd.d
    public final int x() {
        return this.T;
    }

    @Override // vd.d
    public final int z() {
        return this.f24503b0;
    }
}
