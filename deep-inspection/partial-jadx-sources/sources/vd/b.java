package vd;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.util.ResourceUtil;
import com.sec.android.app.launcher.R;
import gi.k;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends d {
    public final MutableStateFlow A;
    public final MutableStateFlow B;
    public final MutableStateFlow C;
    public int D;
    public int E;
    public final MutableStateFlow F;
    public final MutableStateFlow G;
    public final MutableStateFlow H;
    public final MutableStateFlow I;
    public final MutableStateFlow J;
    public final MutableStateFlow K;
    public int L;
    public int M;
    public int N;
    public int O;
    public int P;
    public final MutableStateFlow Q;
    public final MutableStateFlow R;
    public final MutableStateFlow S;
    public final MutableStateFlow T;
    public int U;
    public int V;
    public int W;
    public int X;
    public int Y;
    public int Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public int f24476a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public int f24477b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public int f24478c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public int f24479d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public int f24480e0;
    public int f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public final int f24481g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public int f24482h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public int f24483i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public int f24484j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public int f24485k0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public int f24486l0;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public int f24487m0;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public int f24488n0;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public int f24489o0;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public int f24490p0;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public int f24491q0;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public int f24492r0;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public int f24493s0;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public final MutableStateFlow f24494t0;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final /* synthetic */ int f24495u;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public int f24496u0;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final CombinedDexInfo f24497v;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public int f24498v0;
    public final td.a w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final MutableStateFlow f24499x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final MutableStateFlow f24500y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final MutableStateFlow f24501z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(Context context, WindowBounds windowBounds, CombinedDexInfo combinedDexInfo, td.a aVar, int i6) {
        super(context, windowBounds);
        this.f24495u = i6;
        if (i6 != 1) {
            k.m(context, "context");
            k.m(windowBounds, "windowBounds");
            k.m(aVar, "marqueeLogic");
            this.f24497v = combinedDexInfo;
            this.w = aVar;
            this.f24499x = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.docked_left_contextual_button_width, U())));
            this.f24500y = StateFlowKt.MutableStateFlow(0);
            this.f24501z = StateFlowKt.MutableStateFlow(0);
            MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.docked_all_apps_button_margin_start, U())));
            this.A = MutableStateFlow;
            MutableStateFlow MutableStateFlow2 = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.docked_all_apps_button_margin_end, U())));
            this.B = MutableStateFlow2;
            this.C = StateFlowKt.MutableStateFlow(Integer.valueOf(((Number) MutableStateFlow2.getValue()).intValue() + ((Number) MutableStateFlow.getValue()).intValue() + d(R.dimen.task_bar_all_apps_button_width)));
            this.E = e(R.fraction.docked_taskbar_margin_end, U());
            this.F = StateFlowKt.MutableStateFlow(0);
            this.G = StateFlowKt.MutableStateFlow(0);
            this.H = StateFlowKt.MutableStateFlow(0);
            this.I = StateFlowKt.MutableStateFlow(0);
            this.J = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.se_taskbar_navigation_button_margin_start_tablet, U())));
            this.K = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.se_taskbar_navigation_button_margin_end_tablet, U())));
            this.L = e(R.fraction.se_taskbar_navigation_button_size_tablet, U());
            this.M = e(R.fraction.se_taskbar_navigation_button_size_wide_tablet, U());
            this.N = e(R.fraction.se_taskbar_navigation_button_padding, U());
            this.O = e(R.fraction.navigation_button_width_tablet_docked, U());
            this.P = e(R.fraction.navigation_button_margin_start_tablet_docked, U());
            this.Q = StateFlowKt.MutableStateFlow(0);
            this.R = StateFlowKt.MutableStateFlow(0);
            this.S = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.docked_right_contextual_button_margin_start, U())));
            this.T = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.docked_right_contextual_button_width, U())));
            this.U = e(R.fraction.divider_margin_horizontal, U());
            this.V = e(R.fraction.divider_width, U());
            this.W = e(R.fraction.icon_default_width, U());
            this.X = e(R.fraction.icon_default_width_gesture, U());
            this.Y = e(R.fraction.icon_width_ratio, U());
            this.Z = e(R.fraction.icon_width_ratio_gesture, U());
            this.f24476a0 = d(R.dimen.icon_max_width);
            this.f24477b0 = d(R.dimen.icon_max_width_gesture);
            this.f24478c0 = d(R.dimen.icon_max_width_gesture_hint);
            this.f24479d0 = d(R.dimen.icon_max_width_gesture_hint_docked);
            this.f24481g0 = d(R.dimen.icon_max_padding);
            e(R.fraction.icon_region_width, U());
            e(R.fraction.hotseat_page_side_padding_width_ratio_tablet, U());
            e(R.fraction.hotseat_height_ratio_tablet, y());
            ResourceUtil.INSTANCE.getNavbarSize(false);
            this.f24483i0 = e(R.fraction.navbar_bottom_gesture_ratio, Math.min(U(), y()));
            this.f24484j0 = e(R.fraction.navbar_side_and_bottom_gesture_ratio, Math.min(U(), y()));
            this.f24485k0 = e(R.fraction.navbar_gesture_gap_ratio, Math.min(U(), y()));
            e(R.fraction.navbar_gesture_space_ratio, Math.min(U(), y()));
            this.f24486l0 = e(R.fraction.floating_taskbar_app_icon_size_tablet, windowBounds.getWidth());
            this.f24487m0 = e(R.fraction.floating_taskbar_app_icon_size_max_tablet, windowBounds.getWidth());
            this.f24488n0 = e(R.fraction.floating_taskbar_app_icon_size_min_tablet, windowBounds.getWidth());
            this.f24489o0 = e(R.fraction.floating_taskbar_app_icon_size_ratio_tablet, windowBounds.getWidth());
            this.f24490p0 = e(R.fraction.floating_taskbar_app_icon_size_max_padding_tablet, windowBounds.getWidth());
            this.f24491q0 = e(R.fraction.floating_taskbar_app_icon_size_max_padding_small_tablet, windowBounds.getWidth());
            this.f24492r0 = e(R.fraction.floating_taskbar_carrier_height_min_by_height_tablet, windowBounds.getHeight());
            this.f24493s0 = e(R.fraction.floating_taskbar_carrier_width_max_by_width_tablet, windowBounds.getWidth());
            this.f24494t0 = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.floating_taskbar_carrier_height_by_icon_tablet, z())));
            this.f24496u0 = e(R.fraction.docked_taskbar_icon_default_width, U());
            this.f24498v0 = e(R.fraction.docked_taskbar_icon_default_width_small, U());
            return;
        }
        k.m(context, "context");
        k.m(windowBounds, "windowBounds");
        k.m(aVar, "marqueeLogic");
        super(context, windowBounds);
        this.f24497v = combinedDexInfo;
        this.w = aVar;
        this.f24499x = StateFlowKt.MutableStateFlow(Integer.valueOf(Math.max(e(R.fraction.left_contextual_button_width, U()), d(R.dimen.nav_contextual_button_min_size))));
        this.f24500y = StateFlowKt.MutableStateFlow(0);
        this.f24501z = StateFlowKt.MutableStateFlow(0);
        MutableStateFlow MutableStateFlow3 = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.all_apps_button_margin_start, U())));
        this.A = MutableStateFlow3;
        MutableStateFlow MutableStateFlow4 = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.taskbar_margin_start, U())));
        this.B = MutableStateFlow4;
        this.C = StateFlowKt.MutableStateFlow(Integer.valueOf(((Number) MutableStateFlow4.getValue()).intValue() + ((Number) MutableStateFlow3.getValue()).intValue() + d(R.dimen.task_bar_all_apps_button_width)));
        this.E = e(R.fraction.taskbar_margin_end, U());
        this.F = StateFlowKt.MutableStateFlow(0);
        this.G = StateFlowKt.MutableStateFlow(0);
        this.H = StateFlowKt.MutableStateFlow(0);
        this.I = StateFlowKt.MutableStateFlow(0);
        this.J = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.se_taskbar_navigation_button_margin_start_tablet, U())));
        this.K = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.se_taskbar_navigation_button_margin_end_tablet, U())));
        this.L = e(R.fraction.se_taskbar_navigation_button_size_tablet, U());
        this.M = e(R.fraction.se_taskbar_navigation_button_size_wide_tablet, U());
        this.N = e(R.fraction.se_taskbar_navigation_button_padding_tablet, U());
        this.O = e(R.fraction.navigation_button_width_tablet_docked, U());
        this.P = e(R.fraction.navigation_button_margin_start_tablet_docked, U());
        this.Q = StateFlowKt.MutableStateFlow(0);
        this.R = StateFlowKt.MutableStateFlow(0);
        this.S = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.right_contextual_button_margin_start, U())));
        this.T = StateFlowKt.MutableStateFlow(Integer.valueOf(Math.max(e(R.fraction.right_contextual_button_width, U()), d(R.dimen.nav_contextual_button_min_size))));
        this.U = e(R.fraction.divider_margin_horizontal, U());
        this.V = e(R.fraction.divider_width, U());
        this.W = e(R.fraction.icon_default_width, U());
        this.X = e(R.fraction.icon_default_width_gesture, U());
        this.Y = e(R.fraction.icon_width_ratio, U());
        this.Z = e(R.fraction.icon_width_ratio_gesture, U());
        this.f24476a0 = d(R.dimen.icon_max_width);
        this.f24477b0 = d(R.dimen.icon_max_width_gesture);
        this.f24478c0 = d(R.dimen.icon_max_width_gesture_hint);
        this.f24479d0 = d(R.dimen.icon_max_width_gesture_hint_docked);
        this.f24481g0 = d(R.dimen.icon_max_padding);
        e(R.fraction.icon_region_width, U());
        e(R.fraction.hotseat_page_side_padding_width_ratio_tablet, U());
        e(R.fraction.hotseat_height_ratio_tablet, y());
        ResourceUtil.INSTANCE.getNavbarSize(false);
        this.f24483i0 = e(R.fraction.navbar_bottom_gesture_ratio, Math.min(U(), y()));
        this.f24484j0 = e(R.fraction.navbar_side_and_bottom_gesture_ratio, Math.min(U(), y()));
        this.f24485k0 = e(R.fraction.navbar_gesture_gap_ratio, Math.min(U(), y()));
        e(R.fraction.navbar_gesture_space_ratio, Math.min(U(), y()));
        this.f24486l0 = e(R.fraction.floating_taskbar_app_icon_size_tablet, windowBounds.getWidth());
        this.f24487m0 = e(R.fraction.floating_taskbar_app_icon_size_max_tablet, windowBounds.getWidth());
        this.f24488n0 = e(R.fraction.floating_taskbar_app_icon_size_min_tablet, windowBounds.getWidth());
        this.f24489o0 = e(R.fraction.floating_taskbar_app_icon_size_ratio_tablet, windowBounds.getWidth());
        this.f24490p0 = e(R.fraction.floating_taskbar_app_icon_size_max_padding_tablet, windowBounds.getWidth());
        this.f24491q0 = e(R.fraction.floating_taskbar_app_icon_size_max_padding_small_tablet, windowBounds.getWidth());
        this.f24492r0 = e(R.fraction.floating_taskbar_carrier_height_min_by_height_tablet, windowBounds.getHeight());
        this.f24493s0 = e(R.fraction.floating_taskbar_carrier_width_max_by_width_tablet, windowBounds.getWidth());
        this.f24494t0 = StateFlowKt.MutableStateFlow(Integer.valueOf(e(R.fraction.floating_taskbar_carrier_height_by_icon_tablet, z())));
        this.f24496u0 = e(R.fraction.docked_taskbar_icon_default_width, U());
        this.f24498v0 = e(R.fraction.docked_taskbar_icon_default_width_small, U());
    }

    @Override // vd.d
    public final int A() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.f24482h0;
    }

    @Override // vd.d
    public final MutableStateFlow B() {
        return this.f24499x;
    }

    @Override // vd.d
    public final int C() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.f24483i0;
    }

    @Override // vd.d
    public final int D() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.f24485k0;
    }

    @Override // vd.d
    public final int E() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.f24484j0;
    }

    @Override // vd.d
    public final int F() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.P;
    }

    @Override // vd.d
    public final MutableStateFlow G() {
        return this.R;
    }

    @Override // vd.d
    public final MutableStateFlow H() {
        return this.Q;
    }

    @Override // vd.d
    public final int I() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.N;
    }

    @Override // vd.d
    public final int J() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.L;
    }

    @Override // vd.d
    public final int K() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.M;
    }

    @Override // vd.d
    public final int L() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.O;
    }

    @Override // vd.d
    public final MutableStateFlow M() {
        return this.S;
    }

    @Override // vd.d
    public final MutableStateFlow N() {
        return this.T;
    }

    @Override // vd.d
    public final int O() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.E;
    }

    @Override // vd.d
    public final int P() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.D;
    }

    @Override // vd.d
    public final MutableStateFlow Q() {
        return this.I;
    }

    @Override // vd.d
    public final MutableStateFlow R() {
        return this.F;
    }

    @Override // vd.d
    public final MutableStateFlow S() {
        return this.G;
    }

    @Override // vd.d
    public final MutableStateFlow T() {
        return this.H;
    }

    @Override // vd.d
    public final void V(int i6, boolean z2, boolean z3, boolean z9, int i10, boolean z10, boolean z11) {
        int i11;
        int iMin;
        int i12;
        int iE0;
        int i13;
        int i14;
        int i15;
        int iMin2;
        int i16;
        int iE1;
        int iF;
        int iZ;
        int i17;
        int i18;
        int i19 = this.f24481g0;
        MutableStateFlow mutableStateFlow = this.T;
        MutableStateFlow mutableStateFlow2 = this.S;
        MutableStateFlow mutableStateFlow3 = this.C;
        MutableStateFlow mutableStateFlow4 = this.f24499x;
        int i20 = this.f24495u;
        Object obj = this.f24615h;
        CombinedDexInfo combinedDexInfo = this.f24497v;
        switch (i20) {
            case 0:
                W(z2, z3, z9, z11);
                if (!z9) {
                    if (combinedDexInfo.isDockedTaskbar().getValue().booleanValue()) {
                        if (ResourceUtil.INSTANCE.getScreenInches((Context) obj) >= 10.0d) {
                            if (z2) {
                                iMin2 = Math.min((h0() * (8 - i6)) + this.f24496u0, z3 ? f0() : e0());
                            } else {
                                iMin2 = Math.min((g0() * (8 - i6)) + this.f24496u0, d0());
                            }
                        } else if (z2) {
                            iMin2 = Math.min((h0() * (10 - i6)) + this.f24498v0, z3 ? f0() : e0());
                        } else {
                            iMin2 = Math.min((g0() * (10 - i6)) + this.f24498v0, z3 ? f0() : d0());
                        }
                    } else if (z2) {
                        switch (i20) {
                            case 0:
                                i16 = this.X;
                                break;
                            default:
                                i16 = this.X;
                                break;
                        }
                        int iH0 = (h0() * (8 - i6)) + i16;
                        if (z3) {
                            switch (i20) {
                                case 0:
                                    iE1 = this.f24478c0;
                                    break;
                                default:
                                    iE1 = this.f24478c0;
                                    break;
                            }
                        } else {
                            iE1 = e0();
                        }
                        iMin2 = Math.min(iH0, iE1);
                    } else {
                        switch (i20) {
                            case 0:
                                i15 = this.W;
                                break;
                            default:
                                i15 = this.W;
                                break;
                        }
                        iMin2 = Math.min((g0() * (8 - i6)) + i15, d0());
                    }
                    j0(iMin2);
                    if (z2) {
                        iF = 0;
                    } else {
                        iF = (F() + L()) * 3;
                    }
                    if (z10) {
                        Context context = (Context) obj;
                        iZ = z() + ((int) context.getResources().getFraction(R.fraction.more_task_icon_width, context.getResources().getDisplayMetrics().widthPixels, 1));
                    } else {
                        iZ = 0;
                    }
                    if (i6 != 0) {
                        int iAbs = Math.abs(U() - (((Number) mutableStateFlow.getValue()).intValue() + (((Number) mutableStateFlow2.getValue()).intValue() + (((w() * 2) + (x() + (O() + (((z() * i6) + (P() + (((Number) mutableStateFlow3.getValue()).intValue() + ((Number) mutableStateFlow4.getValue()).intValue()))) + iZ)))) + iF)))) / (i6 * 2);
                        if (iAbs <= i19) {
                            i19 = iAbs;
                        }
                        switch (i20) {
                            case 0:
                                this.f0 = i19;
                                break;
                            default:
                                this.f0 = i19;
                                break;
                        }
                    }
                } else {
                    switch (i20) {
                        case 0:
                            i17 = this.f24486l0;
                            break;
                        default:
                            i17 = this.f24486l0;
                            break;
                    }
                    int i21 = 10 - i6;
                    switch (i20) {
                        case 0:
                            i18 = this.f24489o0;
                            break;
                        default:
                            i18 = this.f24489o0;
                            break;
                    }
                    int iB0 = (i18 * i21) + i17;
                    if (iB0 < c0()) {
                        iB0 = c0();
                    } else if (iB0 > b0()) {
                        iB0 = b0();
                    }
                    j0(iB0);
                }
                l0(z9);
                k0(i6, z9);
                m0(z9);
                n0(z9);
                break;
            default:
                int iIntValue = 0;
                W(z2, z3, z9, false);
                if (!z9) {
                    if (combinedDexInfo.isDockedTaskbar().getValue().booleanValue()) {
                        if (ResourceUtil.INSTANCE.getScreenInches((Context) obj) >= 10.0d) {
                            if (z2) {
                                iMin = Math.min((h0() * (8 - i6)) + this.f24496u0, z3 ? f0() : e0());
                            } else {
                                iMin = Math.min((g0() * (8 - i6)) + this.f24496u0, d0());
                            }
                        } else if (z2) {
                            iMin = Math.min((h0() * (10 - i6)) + this.f24498v0, z3 ? f0() : e0());
                        } else {
                            iMin = Math.min((g0() * (10 - i6)) + this.f24498v0, z3 ? f0() : d0());
                        }
                    } else if (z2) {
                        switch (i20) {
                            case 0:
                                i12 = this.X;
                                break;
                            default:
                                i12 = this.X;
                                break;
                        }
                        int iH1 = (h0() * (8 - i6)) + i12;
                        if (z3) {
                            switch (i20) {
                                case 0:
                                    iE0 = this.f24478c0;
                                    break;
                                default:
                                    iE0 = this.f24478c0;
                                    break;
                            }
                        } else {
                            iE0 = e0();
                        }
                        iMin = Math.min(iH1, iE0);
                    } else {
                        switch (i20) {
                            case 0:
                                i11 = this.W;
                                break;
                            default:
                                i11 = this.W;
                                break;
                        }
                        iMin = Math.min((g0() * (8 - i6)) + i11, d0());
                    }
                    j0(iMin);
                    if (!z2) {
                        iIntValue = (((Number) this.J.getValue()).intValue() + (i10 == 0 ? J() : K())) * 3;
                    }
                    if (i6 != 0) {
                        int iAbs2 = Math.abs(U() - (((Number) mutableStateFlow.getValue()).intValue() + (((Number) mutableStateFlow2.getValue()).intValue() + (((w() * 2) + (x() + (O() + ((z() * i6) + (P() + (((Number) mutableStateFlow3.getValue()).intValue() + ((Number) mutableStateFlow4.getValue()).intValue())))))) + iIntValue)))) / (i6 * 2);
                        if (iAbs2 <= i19) {
                            i19 = iAbs2;
                        }
                        switch (i20) {
                            case 0:
                                this.f0 = i19;
                                break;
                            default:
                                this.f0 = i19;
                                break;
                        }
                    }
                } else {
                    switch (i20) {
                        case 0:
                            i13 = this.f24486l0;
                            break;
                        default:
                            i13 = this.f24486l0;
                            break;
                    }
                    int i22 = 10 - i6;
                    switch (i20) {
                        case 0:
                            i14 = this.f24489o0;
                            break;
                        default:
                            i14 = this.f24489o0;
                            break;
                    }
                    int iB1 = (i14 * i22) + i13;
                    if (iB1 < c0()) {
                        iB1 = c0();
                    } else if (iB1 > b0()) {
                        iB1 = b0();
                    }
                    j0(iB1);
                }
                l0(z9);
                k0(i6, z9);
                m0(z9);
                n0(z9);
                break;
        }
    }

    @Override // vd.d
    public final void W(boolean z2, boolean z3, boolean z9, boolean z10) {
        int iA;
        int iA2;
        MutableStateFlow mutableStateFlow = this.R;
        MutableStateFlow mutableStateFlow2 = this.Q;
        MutableStateFlow mutableStateFlow3 = this.H;
        MutableStateFlow mutableStateFlow4 = this.I;
        MutableStateFlow mutableStateFlow5 = this.F;
        int i6 = this.f24495u;
        td.a aVar = this.w;
        WindowBounds windowBounds = this.f24514i;
        int iA3 = 0;
        switch (i6) {
            case 0:
                this.G.setValue(0);
                if (z2 && z9) {
                    iA2 = e(R.fraction.floating_taskbar_carrier_margin_end_fold, windowBounds.getWidth());
                } else {
                    iA2 = (!z2 || z9) ? 0 : aVar.a();
                }
                mutableStateFlow5.setValue(Integer.valueOf(iA2));
                mutableStateFlow4.setValue(Integer.valueOf((z2 && z3 && !z9) ? d(R.dimen.navbar_gesture_handle_height) : 0));
                mutableStateFlow3.setValue(Integer.valueOf((z9 || z2) ? 0 : aVar.b()));
                this.f24500y.setValue(Integer.valueOf((z2 && z3 && !z9) ? e(R.fraction.docked_all_apps_button_margin_top, U()) : 0));
                this.f24501z.setValue(Integer.valueOf((z2 && z10) ? windowBounds.getInsets().bottom : 0));
                mutableStateFlow2.setValue(Integer.valueOf((z2 || z9) ? 0 : aVar.b()));
                if (!z2 && !z9) {
                    iA3 = aVar.a();
                }
                mutableStateFlow.setValue(Integer.valueOf(iA3));
                break;
            default:
                if (z2 && z9) {
                    iA = e(R.fraction.floating_taskbar_carrier_margin_end_fold, windowBounds.getWidth());
                } else {
                    iA = (!z2 || z9) ? 0 : aVar.a();
                }
                mutableStateFlow5.setValue(Integer.valueOf(iA));
                mutableStateFlow4.setValue(Integer.valueOf((z2 && z3 && !z9) ? d(R.dimen.navbar_gesture_handle_height) : 0));
                mutableStateFlow3.setValue(Integer.valueOf((z9 || z2) ? 0 : aVar.b()));
                mutableStateFlow2.setValue(Integer.valueOf((z2 || z9) ? 0 : aVar.b()));
                if (!z2 && !z9) {
                    iA3 = aVar.a();
                }
                mutableStateFlow.setValue(Integer.valueOf(iA3));
                break;
        }
    }

    @Override // vd.d
    public final void X(int i6) {
        switch (this.f24495u) {
            case 0:
                i0(i6);
                break;
            default:
                i0(i6);
                break;
        }
    }

    @Override // vd.d
    public final void Y() {
        MutableStateFlow mutableStateFlow = this.T;
        MutableStateFlow mutableStateFlow2 = this.S;
        MutableStateFlow mutableStateFlow3 = this.K;
        MutableStateFlow mutableStateFlow4 = this.J;
        MutableStateFlow mutableStateFlow5 = this.C;
        MutableStateFlow mutableStateFlow6 = this.f24499x;
        MutableStateFlow mutableStateFlow7 = this.B;
        MutableStateFlow mutableStateFlow8 = this.A;
        int i6 = this.f24495u;
        switch (i6) {
            case 0:
                mutableStateFlow6.setValue(Integer.valueOf(e(R.fraction.docked_left_contextual_button_width, U())));
                mutableStateFlow8.setValue(Integer.valueOf(e(R.fraction.docked_all_apps_button_margin_start, U())));
                mutableStateFlow7.setValue(Integer.valueOf(e(R.fraction.docked_all_apps_button_margin_end, U())));
                mutableStateFlow5.setValue(Integer.valueOf(((Number) mutableStateFlow7.getValue()).intValue() + ((Number) mutableStateFlow8.getValue()).intValue() + d(R.dimen.task_bar_all_apps_button_width)));
                switch (i6) {
                    case 0:
                        this.D = 0;
                        break;
                    default:
                        this.D = 0;
                        break;
                }
                int iE = e(R.fraction.taskbar_margin_end, U());
                switch (i6) {
                    case 0:
                        this.E = iE;
                        break;
                    default:
                        this.E = iE;
                        break;
                }
                mutableStateFlow4.setValue(Integer.valueOf(e(R.fraction.se_taskbar_navigation_button_margin_start_tablet, U())));
                mutableStateFlow3.setValue(Integer.valueOf(e(R.fraction.se_taskbar_navigation_button_margin_end_tablet, U())));
                int iE2 = e(R.fraction.se_taskbar_navigation_button_size_tablet, U());
                switch (i6) {
                    case 0:
                        this.L = iE2;
                        break;
                    default:
                        this.L = iE2;
                        break;
                }
                int iE3 = e(R.fraction.se_taskbar_navigation_button_size_wide_tablet, U());
                switch (i6) {
                    case 0:
                        this.M = iE3;
                        break;
                    default:
                        this.M = iE3;
                        break;
                }
                int iE4 = e(R.fraction.se_taskbar_navigation_button_padding, U());
                switch (i6) {
                    case 0:
                        this.N = iE4;
                        break;
                    default:
                        this.N = iE4;
                        break;
                }
                int iE5 = e(R.fraction.navigation_button_width_tablet_docked, U());
                switch (i6) {
                    case 0:
                        this.O = iE5;
                        break;
                    default:
                        this.O = iE5;
                        break;
                }
                int iE6 = e(R.fraction.navigation_button_margin_start_tablet_docked, U());
                switch (i6) {
                    case 0:
                        this.P = iE6;
                        break;
                    default:
                        this.P = iE6;
                        break;
                }
                mutableStateFlow2.setValue(Integer.valueOf(e(R.fraction.docked_right_contextual_button_margin_start, U())));
                mutableStateFlow.setValue(Integer.valueOf(e(R.fraction.docked_right_contextual_button_width, U())));
                int iE7 = e(R.fraction.divider_margin_horizontal, U());
                switch (i6) {
                    case 0:
                        this.U = iE7;
                        break;
                    default:
                        this.U = iE7;
                        break;
                }
                int iE8 = e(R.fraction.divider_width, U());
                switch (i6) {
                    case 0:
                        this.V = iE8;
                        break;
                    default:
                        this.V = iE8;
                        break;
                }
                int iE9 = e(R.fraction.icon_default_width, U());
                switch (i6) {
                    case 0:
                        this.W = iE9;
                        break;
                    default:
                        this.W = iE9;
                        break;
                }
                int iD = d(R.dimen.icon_max_width);
                switch (i6) {
                    case 0:
                        this.f24476a0 = iD;
                        break;
                    default:
                        this.f24476a0 = iD;
                        break;
                }
                int iD2 = d(R.dimen.icon_max_width_gesture);
                switch (i6) {
                    case 0:
                        this.f24477b0 = iD2;
                        break;
                    default:
                        this.f24477b0 = iD2;
                        break;
                }
                int iD3 = d(R.dimen.icon_max_width_gesture_hint);
                switch (i6) {
                    case 0:
                        this.f24478c0 = iD3;
                        break;
                    default:
                        this.f24478c0 = iD3;
                        break;
                }
                this.f24479d0 = d(R.dimen.icon_max_width_gesture_hint_docked);
                int iE10 = e(R.fraction.icon_default_width_gesture, U());
                switch (i6) {
                    case 0:
                        this.X = iE10;
                        break;
                    default:
                        this.X = iE10;
                        break;
                }
                int iE11 = e(R.fraction.icon_width_ratio, U());
                switch (i6) {
                    case 0:
                        this.Y = iE11;
                        break;
                    default:
                        this.Y = iE11;
                        break;
                }
                int iE12 = e(R.fraction.icon_width_ratio_gesture, U());
                switch (i6) {
                    case 0:
                        this.Z = iE12;
                        break;
                    default:
                        this.Z = iE12;
                        break;
                }
                e(R.fraction.icon_region_width, U());
                this.f24496u0 = e(R.fraction.docked_taskbar_icon_default_width, U());
                this.f24498v0 = e(R.fraction.docked_taskbar_icon_default_width_small, U());
                e(R.fraction.hotseat_height_ratio_tablet, y());
                ResourceUtil.INSTANCE.getNavbarSize(false);
                e(R.fraction.hotseat_page_side_padding_width_ratio_tablet, U());
                int iE13 = e(R.fraction.navbar_bottom_gesture_ratio, Math.min(U(), y()));
                switch (i6) {
                    case 0:
                        this.f24483i0 = iE13;
                        break;
                    default:
                        this.f24483i0 = iE13;
                        break;
                }
                int iE14 = e(R.fraction.navbar_side_and_bottom_gesture_ratio, Math.min(U(), y()));
                switch (i6) {
                    case 0:
                        this.f24484j0 = iE14;
                        break;
                    default:
                        this.f24484j0 = iE14;
                        break;
                }
                int iE15 = e(R.fraction.navbar_gesture_gap_ratio, Math.min(U(), y()));
                switch (i6) {
                    case 0:
                        this.f24485k0 = iE15;
                        break;
                    default:
                        this.f24485k0 = iE15;
                        break;
                }
                e(R.fraction.navbar_gesture_space_ratio, Math.min(U(), y()));
                WindowBounds windowBounds = this.f24514i;
                int iE16 = e(R.fraction.floating_taskbar_app_icon_size_tablet, windowBounds.getWidth());
                switch (i6) {
                    case 0:
                        this.f24486l0 = iE16;
                        break;
                    default:
                        this.f24486l0 = iE16;
                        break;
                }
                int iE17 = e(R.fraction.floating_taskbar_app_icon_size_max_tablet, windowBounds.getWidth());
                switch (i6) {
                    case 0:
                        this.f24487m0 = iE17;
                        break;
                    default:
                        this.f24487m0 = iE17;
                        break;
                }
                int iE18 = e(R.fraction.floating_taskbar_app_icon_size_min_tablet, windowBounds.getWidth());
                switch (i6) {
                    case 0:
                        this.f24488n0 = iE18;
                        break;
                    default:
                        this.f24488n0 = iE18;
                        break;
                }
                int iE19 = e(R.fraction.floating_taskbar_app_icon_size_ratio_tablet, windowBounds.getWidth());
                switch (i6) {
                    case 0:
                        this.f24489o0 = iE19;
                        break;
                    default:
                        this.f24489o0 = iE19;
                        break;
                }
                int iE20 = e(R.fraction.floating_taskbar_app_icon_padding_tablet, windowBounds.getWidth());
                switch (i6) {
                    case 0:
                        this.f24490p0 = iE20;
                        break;
                    default:
                        this.f24490p0 = iE20;
                        break;
                }
                int iE21 = e(R.fraction.floating_taskbar_app_icon_padding_tablet_small_count, windowBounds.getWidth());
                switch (i6) {
                    case 0:
                        this.f24491q0 = iE21;
                        break;
                    default:
                        this.f24491q0 = iE21;
                        break;
                }
                int iE22 = e(R.fraction.floating_taskbar_carrier_height_min_by_height_tablet, windowBounds.getHeight());
                switch (i6) {
                    case 0:
                        this.f24492r0 = iE22;
                        break;
                    default:
                        this.f24492r0 = iE22;
                        break;
                }
                int iE23 = e(R.fraction.floating_taskbar_carrier_width_max_by_width_tablet, windowBounds.getWidth());
                switch (i6) {
                    case 0:
                        this.f24493s0 = iE23;
                        break;
                    default:
                        this.f24493s0 = iE23;
                        break;
                }
                break;
            default:
                mutableStateFlow6.setValue(Integer.valueOf(Math.max(e(R.fraction.left_contextual_button_width, U()), d(R.dimen.nav_contextual_button_min_size))));
                mutableStateFlow8.setValue(Integer.valueOf(e(R.fraction.all_apps_button_margin_start, U())));
                mutableStateFlow7.setValue(Integer.valueOf(e(R.fraction.taskbar_margin_start, U())));
                mutableStateFlow5.setValue(Integer.valueOf(((Number) mutableStateFlow7.getValue()).intValue() + ((Number) mutableStateFlow8.getValue()).intValue() + d(R.dimen.task_bar_all_apps_button_width)));
                switch (i6) {
                    case 0:
                        this.D = 0;
                        break;
                    default:
                        this.D = 0;
                        break;
                }
                int iE24 = e(R.fraction.taskbar_margin_end, U());
                switch (i6) {
                    case 0:
                        this.E = iE24;
                        break;
                    default:
                        this.E = iE24;
                        break;
                }
                mutableStateFlow4.setValue(Integer.valueOf(e(R.fraction.se_taskbar_navigation_button_margin_start_tablet, U())));
                mutableStateFlow3.setValue(Integer.valueOf(e(R.fraction.se_taskbar_navigation_button_margin_end_tablet, U())));
                int iE25 = e(R.fraction.se_taskbar_navigation_button_size_tablet, U());
                switch (i6) {
                    case 0:
                        this.L = iE25;
                        break;
                    default:
                        this.L = iE25;
                        break;
                }
                int iE26 = e(R.fraction.se_taskbar_navigation_button_size_wide_tablet, U());
                switch (i6) {
                    case 0:
                        this.M = iE26;
                        break;
                    default:
                        this.M = iE26;
                        break;
                }
                int iE27 = e(R.fraction.se_taskbar_navigation_button_padding_tablet, U());
                switch (i6) {
                    case 0:
                        this.N = iE27;
                        break;
                    default:
                        this.N = iE27;
                        break;
                }
                int iE28 = e(R.fraction.navigation_button_width_tablet_docked, U());
                switch (i6) {
                    case 0:
                        this.O = iE28;
                        break;
                    default:
                        this.O = iE28;
                        break;
                }
                int iE29 = e(R.fraction.navigation_button_margin_start_tablet_docked, U());
                switch (i6) {
                    case 0:
                        this.P = iE29;
                        break;
                    default:
                        this.P = iE29;
                        break;
                }
                mutableStateFlow2.setValue(Integer.valueOf(e(R.fraction.right_contextual_button_margin_start, U())));
                mutableStateFlow.setValue(Integer.valueOf(Math.max(e(R.fraction.right_contextual_button_width, U()), d(R.dimen.nav_contextual_button_min_size))));
                int iE30 = e(R.fraction.divider_margin_horizontal, U());
                switch (i6) {
                    case 0:
                        this.U = iE30;
                        break;
                    default:
                        this.U = iE30;
                        break;
                }
                int iE31 = e(R.fraction.divider_width, U());
                switch (i6) {
                    case 0:
                        this.V = iE31;
                        break;
                    default:
                        this.V = iE31;
                        break;
                }
                int iE32 = e(R.fraction.icon_default_width, U());
                switch (i6) {
                    case 0:
                        this.W = iE32;
                        break;
                    default:
                        this.W = iE32;
                        break;
                }
                int iD4 = d(R.dimen.icon_max_width);
                switch (i6) {
                    case 0:
                        this.f24476a0 = iD4;
                        break;
                    default:
                        this.f24476a0 = iD4;
                        break;
                }
                int iD5 = d(R.dimen.icon_max_width_gesture);
                switch (i6) {
                    case 0:
                        this.f24477b0 = iD5;
                        break;
                    default:
                        this.f24477b0 = iD5;
                        break;
                }
                int iD6 = d(R.dimen.icon_max_width_gesture_hint);
                switch (i6) {
                    case 0:
                        this.f24478c0 = iD6;
                        break;
                    default:
                        this.f24478c0 = iD6;
                        break;
                }
                int iE33 = e(R.fraction.icon_default_width_gesture, U());
                switch (i6) {
                    case 0:
                        this.X = iE33;
                        break;
                    default:
                        this.X = iE33;
                        break;
                }
                int iE34 = e(R.fraction.icon_width_ratio, U());
                switch (i6) {
                    case 0:
                        this.Y = iE34;
                        break;
                    default:
                        this.Y = iE34;
                        break;
                }
                int iE35 = e(R.fraction.icon_width_ratio_gesture, U());
                switch (i6) {
                    case 0:
                        this.Z = iE35;
                        break;
                    default:
                        this.Z = iE35;
                        break;
                }
                e(R.fraction.icon_region_width, U());
                this.f24496u0 = e(R.fraction.docked_taskbar_icon_default_width, U());
                this.f24498v0 = e(R.fraction.docked_taskbar_icon_default_width_small, U());
                e(R.fraction.hotseat_height_ratio_tablet, y());
                ResourceUtil.INSTANCE.getNavbarSize(false);
                e(R.fraction.hotseat_page_side_padding_width_ratio_tablet, U());
                int iE36 = e(R.fraction.navbar_bottom_gesture_ratio, Math.min(U(), y()));
                switch (i6) {
                    case 0:
                        this.f24483i0 = iE36;
                        break;
                    default:
                        this.f24483i0 = iE36;
                        break;
                }
                int iE37 = e(R.fraction.navbar_side_and_bottom_gesture_ratio, Math.min(U(), y()));
                switch (i6) {
                    case 0:
                        this.f24484j0 = iE37;
                        break;
                    default:
                        this.f24484j0 = iE37;
                        break;
                }
                int iE38 = e(R.fraction.navbar_gesture_gap_ratio, Math.min(U(), y()));
                switch (i6) {
                    case 0:
                        this.f24485k0 = iE38;
                        break;
                    default:
                        this.f24485k0 = iE38;
                        break;
                }
                e(R.fraction.navbar_gesture_space_ratio, Math.min(U(), y()));
                WindowBounds windowBounds2 = this.f24514i;
                int iE39 = e(R.fraction.floating_taskbar_app_icon_size_tablet, windowBounds2.getWidth());
                switch (i6) {
                    case 0:
                        this.f24486l0 = iE39;
                        break;
                    default:
                        this.f24486l0 = iE39;
                        break;
                }
                int iE40 = e(R.fraction.floating_taskbar_app_icon_size_max_tablet, windowBounds2.getWidth());
                switch (i6) {
                    case 0:
                        this.f24487m0 = iE40;
                        break;
                    default:
                        this.f24487m0 = iE40;
                        break;
                }
                int iE41 = e(R.fraction.floating_taskbar_app_icon_size_min_tablet, windowBounds2.getWidth());
                switch (i6) {
                    case 0:
                        this.f24488n0 = iE41;
                        break;
                    default:
                        this.f24488n0 = iE41;
                        break;
                }
                int iE42 = e(R.fraction.floating_taskbar_app_icon_size_ratio_tablet, windowBounds2.getWidth());
                switch (i6) {
                    case 0:
                        this.f24489o0 = iE42;
                        break;
                    default:
                        this.f24489o0 = iE42;
                        break;
                }
                int iE43 = e(R.fraction.floating_taskbar_app_icon_padding_tablet, windowBounds2.getWidth());
                switch (i6) {
                    case 0:
                        this.f24490p0 = iE43;
                        break;
                    default:
                        this.f24490p0 = iE43;
                        break;
                }
                int iE44 = e(R.fraction.floating_taskbar_app_icon_padding_tablet_small_count, windowBounds2.getWidth());
                switch (i6) {
                    case 0:
                        this.f24491q0 = iE44;
                        break;
                    default:
                        this.f24491q0 = iE44;
                        break;
                }
                int iE45 = e(R.fraction.floating_taskbar_carrier_height_min_by_height_tablet, windowBounds2.getHeight());
                switch (i6) {
                    case 0:
                        this.f24492r0 = iE45;
                        break;
                    default:
                        this.f24492r0 = iE45;
                        break;
                }
                int iE46 = e(R.fraction.floating_taskbar_carrier_width_max_by_width_tablet, windowBounds2.getWidth());
                switch (i6) {
                    case 0:
                        this.f24493s0 = iE46;
                        break;
                    default:
                        this.f24493s0 = iE46;
                        break;
                }
                break;
        }
    }

    public final int Z(int i6) {
        switch (this.f24495u) {
            case 0:
                int iE = e(R.fraction.panel_layout_side_padding_for_tablet, U());
                if (i6 <= 6) {
                    return iE;
                }
                if (i6 >= 10) {
                    return 0;
                }
                return ((4 - (i6 - 6)) * iE) / 4;
            default:
                int iE2 = e(R.fraction.panel_layout_side_padding_for_tablet, U());
                if (i6 <= 6) {
                    return iE2;
                }
                if (i6 >= 10) {
                    return 0;
                }
                return ((4 - (i6 - 6)) * iE2) / 4;
        }
    }

    public final int a0() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.f24493s0;
    }

    public final int b0() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.f24487m0;
    }

    public final int c0() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.f24488n0;
    }

    public final int d0() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.f24476a0;
    }

    public final int e0() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.f24477b0;
    }

    public final int f0() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.f24479d0;
    }

    public final int g0() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.Y;
    }

    public final int h0() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.Z;
    }

    public final void i0(int i6) {
        switch (this.f24495u) {
            case 0:
                e(R.fraction.hotseat_page_side_padding_width_ratio_tablet, U());
                Z(i6);
                break;
            default:
                e(R.fraction.hotseat_page_side_padding_width_ratio_tablet, U());
                Z(i6);
                break;
        }
    }

    public final void j0(int i6) {
        switch (this.f24495u) {
            case 0:
                this.f24480e0 = i6;
                break;
            default:
                this.f24480e0 = i6;
                break;
        }
    }

    public final void k0(int i6, boolean z2) {
        int i10;
        int iA0;
        int i11;
        int iA1;
        MutableStateFlow mutableStateFlow = this.F;
        MutableStateFlow mutableStateFlow2 = this.C;
        int i12 = this.f24495u;
        switch (i12) {
            case 0:
                int iZ = z();
                if (z2) {
                    if (i6 >= 8) {
                        switch (i12) {
                            case 0:
                                iA1 = this.f24490p0;
                                break;
                            default:
                                iA1 = this.f24490p0;
                                break;
                        }
                    } else {
                        switch (i12) {
                            case 0:
                                iA1 = this.f24491q0;
                                break;
                            default:
                                iA1 = this.f24491q0;
                                break;
                        }
                    }
                    int iIntValue = ((Number) mutableStateFlow.getValue()).intValue() + (w() * 2) + x() + ((Number) mutableStateFlow2.getValue()).intValue();
                    if (((z() + iA1) * i6) + iIntValue > a0()) {
                        iA1 = ((a0() - iIntValue) - (z() * i6)) / i6;
                    }
                } else {
                    switch (i12) {
                        case 0:
                            i11 = this.f0;
                            break;
                        default:
                            i11 = this.f0;
                            break;
                    }
                    iA1 = i11 * 2;
                }
                int i13 = iZ + iA1;
                switch (i12) {
                    case 0:
                        this.f24482h0 = i13;
                        break;
                    default:
                        this.f24482h0 = i13;
                        break;
                }
                break;
            default:
                int iZ2 = z();
                if (z2) {
                    if (i6 >= 8) {
                        switch (i12) {
                            case 0:
                                iA0 = this.f24490p0;
                                break;
                            default:
                                iA0 = this.f24490p0;
                                break;
                        }
                    } else {
                        switch (i12) {
                            case 0:
                                iA0 = this.f24491q0;
                                break;
                            default:
                                iA0 = this.f24491q0;
                                break;
                        }
                    }
                    int iIntValue2 = ((Number) mutableStateFlow.getValue()).intValue() + (w() * 2) + x() + ((Number) mutableStateFlow2.getValue()).intValue();
                    if (((z() + iA0) * i6) + iIntValue2 > a0()) {
                        iA0 = ((a0() - iIntValue2) - (z() * i6)) / i6;
                    }
                } else {
                    switch (i12) {
                        case 0:
                            i10 = this.f0;
                            break;
                        default:
                            i10 = this.f0;
                            break;
                    }
                    iA0 = i10 * 2;
                }
                int i14 = iZ2 + iA0;
                switch (i12) {
                    case 0:
                        this.f24482h0 = i14;
                        break;
                    default:
                        this.f24482h0 = i14;
                        break;
                }
                break;
        }
    }

    public final void l0(boolean z2) {
        MutableStateFlow mutableStateFlow = this.C;
        MutableStateFlow mutableStateFlow2 = this.B;
        MutableStateFlow mutableStateFlow3 = this.A;
        int i6 = this.f24495u;
        WindowBounds windowBounds = this.f24514i;
        switch (i6) {
            case 0:
                if (!z2) {
                    mutableStateFlow3.setValue(Integer.valueOf(e(R.fraction.docked_all_apps_button_margin_start, U())));
                    mutableStateFlow2.setValue(Integer.valueOf(e(R.fraction.docked_taskbar_margin_start, U())));
                    mutableStateFlow.setValue(Integer.valueOf(((Number) mutableStateFlow2.getValue()).intValue() + ((Number) mutableStateFlow3.getValue()).intValue() + d(R.dimen.task_bar_all_apps_button_width)));
                } else {
                    mutableStateFlow3.setValue(Integer.valueOf(e(R.fraction.floating_taskbar_apps_button_start_margin_tablet, windowBounds.getWidth())));
                    mutableStateFlow2.setValue(Integer.valueOf(e(R.fraction.floating_taskbar_apps_button_end_margin_tablet, windowBounds.getWidth())));
                    mutableStateFlow.setValue(Integer.valueOf(((Number) mutableStateFlow2.getValue()).intValue() + ((Number) mutableStateFlow3.getValue()).intValue() + e(R.fraction.floating_taskbar_apps_button_size_by_icon_tablet, z())));
                }
                break;
            default:
                if (!z2) {
                    mutableStateFlow3.setValue(Integer.valueOf(e(R.fraction.all_apps_button_margin_start, U())));
                    mutableStateFlow2.setValue(Integer.valueOf(e(R.fraction.taskbar_margin_start, U())));
                    mutableStateFlow.setValue(Integer.valueOf(((Number) mutableStateFlow2.getValue()).intValue() + ((Number) mutableStateFlow3.getValue()).intValue() + d(R.dimen.task_bar_all_apps_button_width)));
                } else {
                    mutableStateFlow3.setValue(Integer.valueOf(e(R.fraction.floating_taskbar_apps_button_start_margin_tablet, windowBounds.getWidth())));
                    mutableStateFlow2.setValue(Integer.valueOf(e(R.fraction.floating_taskbar_apps_button_end_margin_tablet, windowBounds.getWidth())));
                    mutableStateFlow.setValue(Integer.valueOf(((Number) mutableStateFlow2.getValue()).intValue() + ((Number) mutableStateFlow3.getValue()).intValue() + e(R.fraction.floating_taskbar_apps_button_size_by_icon_tablet, z())));
                }
                break;
        }
    }

    public final void m0(boolean z2) {
        int i6;
        int i10;
        MutableStateFlow mutableStateFlow = this.f24494t0;
        int i11 = this.f24495u;
        int iMax = -1;
        switch (i11) {
            case 0:
                if (z2) {
                    int iE = e(R.fraction.floating_taskbar_carrier_height_by_icon_tablet, z());
                    switch (i11) {
                        case 0:
                            i10 = this.f24492r0;
                            break;
                        default:
                            i10 = this.f24492r0;
                            break;
                    }
                    iMax = Math.max(iE, i10);
                }
                mutableStateFlow.setValue(Integer.valueOf(iMax));
                break;
            default:
                if (z2) {
                    int iE2 = e(R.fraction.floating_taskbar_carrier_height_by_icon_tablet, z());
                    switch (i11) {
                        case 0:
                            i6 = this.f24492r0;
                            break;
                        default:
                            i6 = this.f24492r0;
                            break;
                    }
                    iMax = Math.max(iE2, i6);
                }
                mutableStateFlow.setValue(Integer.valueOf(iMax));
                break;
        }
    }

    @Override // vd.d
    public final MutableStateFlow n() {
        return this.f24501z;
    }

    public final void n0(boolean z2) {
        int i6 = this.f24495u;
        MutableStateFlow mutableStateFlow = this.f24515j;
        switch (i6) {
            case 0:
                mutableStateFlow.setValue(Integer.valueOf(z2 ? e(R.fraction.floating_taskbar_carrier_height_by_icon_tablet, z()) : -1));
                break;
            default:
                mutableStateFlow.setValue(Integer.valueOf(z2 ? e(R.fraction.floating_taskbar_carrier_height_by_icon_tablet, z()) : -1));
                break;
        }
    }

    @Override // vd.d
    public final MutableStateFlow p() {
        return this.B;
    }

    @Override // vd.d
    public final MutableStateFlow s() {
        return this.A;
    }

    @Override // vd.d
    public final MutableStateFlow t() {
        return this.f24500y;
    }

    @Override // vd.d
    public final MutableStateFlow u() {
        return this.C;
    }

    @Override // vd.d
    public final MutableStateFlow v() {
        return this.f24494t0;
    }

    @Override // vd.d
    public final int w() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.U;
    }

    @Override // vd.d
    public final int x() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.V;
    }

    @Override // vd.d
    public final int z() {
        switch (this.f24495u) {
            case 0:
                break;
            default:
                break;
        }
        return this.f24480e0;
    }
}
