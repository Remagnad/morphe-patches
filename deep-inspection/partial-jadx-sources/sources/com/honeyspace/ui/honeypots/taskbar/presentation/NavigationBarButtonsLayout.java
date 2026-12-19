package com.honeyspace.ui.honeypots.taskbar.presentation;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingUtil;
import com.android.systemui.navigationbar.buttons.KeyButtonRipple;
import com.android.systemui.shared.launcher.ViewCompat;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.common.Rune;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.tips.TaskbarRecentTips;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import com.samsung.android.feature.SemFloatingFeature;
import com.sec.android.app.launcher.R;
import dn.n;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import kotlinx.coroutines.flow.StateFlow;
import td.b;
import ud.a;
import vd.d;
import xd.m;

/* JADX INFO: loaded from: classes2.dex */
public final class NavigationBarButtonsLayout extends LinearLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public a f7174e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public TaskbarTips f7175h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public TaskbarRecentTips f7176i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public VibratorUtil f7177j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public m f7178k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public b f7179l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final LinkedHashMap f7180m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f7181n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f7182o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f7183p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ArrayList f7184q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final List f7185r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final boolean f7186s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final float f7187t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final float f7188u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final float f7189v;
    public final float w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean[] f7190x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f7191y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public float f7192z;

    public NavigationBarButtonsLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f7180m = new LinkedHashMap();
        this.f7181n = true;
        this.f7182o = -1;
        this.f7184q = uh.a.Q(4, 2, 1, 64);
        this.f7185r = uh.a.P(128, 256, Integer.valueOf(AppTransitionParams.TransitionParams.FLAG_ALPHA), 1024, Integer.valueOf(ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION));
        String string = SemFloatingFeature.getInstance().getString("SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_NAVIGATION_BAR_THEME");
        k.l(string, "getInstance()\n        .g…IG_NAVIGATION_BAR_THEME\")");
        this.f7186s = n.h0(string, "SupportHardKeyNavigationBar", false);
        this.f7187t = 0.8369565f;
        this.f7188u = 0.6826087f;
        this.f7189v = 0.2f;
        this.w = 0.125f;
        this.f7190x = new boolean[]{false, false, false, false, false};
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0065 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:19:0x0067 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:20:0x0069 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:21:0x006b  */
    /* JADX WARN: Code duplicated, block: B:22:0x006d  */
    /* JADX WARN: Code duplicated, block: B:23:0x0070  */
    /* JADX WARN: Code duplicated, block: B:25:0x0073  */
    /* JADX WARN: Code duplicated, block: B:28:0x0079  */
    /* JADX WARN: Code duplicated, block: B:30:0x007d  */
    /* JADX WARN: Code duplicated, block: B:32:0x0081  */
    /* JADX WARN: Code duplicated, block: B:34:0x0085  */
    /* JADX WARN: Code duplicated, block: B:36:0x0095 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:37:0x0097 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:38:0x0099 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:39:0x009b  */
    /* JADX WARN: Code duplicated, block: B:40:0x009d  */
    /* JADX WARN: Code duplicated, block: B:41:0x00a1  */
    /* JADX WARN: Code duplicated, block: B:42:0x00a5  */
    /* JADX WARN: Code duplicated, block: B:44:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:46:0x00c5  */
    /* JADX WARN: Code duplicated, block: B:48:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:50:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:52:0x00d7  */
    public static final void g(NavigationBarButtonsLayout navigationBarButtonsLayout, int i6) {
        Drawable drawableA;
        Drawable drawable;
        int i10;
        TaskbarTips taskbarTips;
        TaskbarRecentTips taskbarRecentTips;
        VibratorUtil vibratorUtil;
        m mVar;
        int i11;
        int i12;
        LinkedHashMap linkedHashMap = navigationBarButtonsLayout.f7180m;
        Integer numValueOf = Integer.valueOf(i6);
        View viewInflate = LayoutInflater.from(navigationBarButtonsLayout.getContext()).inflate(R.layout.layout_taskbar_nav_button, (ViewGroup) navigationBarButtonsLayout, false);
        k.k(viewInflate, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarKeyButtonView");
        linkedHashMap.put(numValueOf, (NavigationBarKeyButtonView) viewInflate);
        NavigationBarKeyButtonView navigationBarKeyButtonView = (NavigationBarKeyButtonView) navigationBarButtonsLayout.f7180m.get(Integer.valueOf(i6));
        if (navigationBarKeyButtonView != null) {
            b bVar = navigationBarButtonsLayout.f7179l;
            if (bVar == null) {
                k.Z("taskbarIconResourceMapper");
                throw null;
            }
            if (i6 == 1) {
                drawableA = bVar.a("TYPE_BACK");
            } else if (i6 == 2) {
                drawableA = bVar.a("TYPE_HOME");
            } else {
                if (i6 != 4) {
                    if (i6 != 64) {
                        drawable = null;
                    } else {
                        drawableA = bVar.a("TYPE_BACK_ALT");
                    }
                    if (i6 == 1) {
                        i10 = 4;
                    } else {
                        if (i6 != 2) {
                            i12 = 3;
                        } else if (i6 != 4) {
                            i12 = 187;
                        } else if (i6 != 64) {
                            i10 = 0;
                        } else {
                            i10 = 4;
                        }
                        i10 = i12;
                    }
                    taskbarTips = navigationBarButtonsLayout.f7175h;
                    if (taskbarTips != null) {
                        k.Z("taskbarTips");
                        throw null;
                    }
                    taskbarRecentTips = navigationBarButtonsLayout.f7176i;
                    if (taskbarRecentTips != null) {
                        k.Z("taskbarRecentTips");
                        throw null;
                    }
                    vibratorUtil = navigationBarButtonsLayout.f7177j;
                    if (vibratorUtil != null) {
                        k.Z("vibratorUtil");
                        throw null;
                    }
                    mVar = navigationBarButtonsLayout.f7178k;
                    if (mVar != null) {
                        k.Z("taskbarNavButtonController");
                        throw null;
                    }
                    navigationBarKeyButtonView.b(i6, drawable, i10, 0, taskbarTips, taskbarRecentTips, vibratorUtil, mVar);
                    navigationBarKeyButtonView.setFocusable(1);
                    if (i6 == 1) {
                        i11 = R.string.samsung_accessibility_back;
                    } else if (i6 != 2) {
                        i11 = R.string.samsung_accessibility_home;
                    } else if (i6 != 4) {
                        i11 = R.string.samsung_accessibility_recent;
                    } else if (i6 != 64) {
                        i11 = 0;
                    } else {
                        i11 = R.string.samsung_accessibility_back;
                    }
                    if (i11 != 0) {
                        navigationBarKeyButtonView.setContentDescription(navigationBarButtonsLayout.getContext().getResources().getString(i11));
                        navigationBarKeyButtonView.setTooltipText(navigationBarKeyButtonView.getContentDescription());
                    }
                    navigationBarKeyButtonView.setRipple(false);
                }
                drawableA = bVar.a("TYPE_RECENT");
            }
            drawable = drawableA;
            if (i6 == 1) {
                i10 = 4;
            } else {
                if (i6 != 2) {
                    i12 = 3;
                } else if (i6 != 4) {
                    i12 = 187;
                } else if (i6 != 64) {
                    i10 = 0;
                } else {
                    i10 = 4;
                }
                i10 = i12;
            }
            taskbarTips = navigationBarButtonsLayout.f7175h;
            if (taskbarTips != null) {
                k.Z("taskbarTips");
                throw null;
            }
            taskbarRecentTips = navigationBarButtonsLayout.f7176i;
            if (taskbarRecentTips != null) {
                k.Z("taskbarRecentTips");
                throw null;
            }
            vibratorUtil = navigationBarButtonsLayout.f7177j;
            if (vibratorUtil != null) {
                k.Z("vibratorUtil");
                throw null;
            }
            mVar = navigationBarButtonsLayout.f7178k;
            if (mVar != null) {
                k.Z("taskbarNavButtonController");
                throw null;
            }
            navigationBarKeyButtonView.b(i6, drawable, i10, 0, taskbarTips, taskbarRecentTips, vibratorUtil, mVar);
            navigationBarKeyButtonView.setFocusable(1);
            if (i6 == 1) {
                i11 = R.string.samsung_accessibility_back;
            } else if (i6 != 2) {
                i11 = R.string.samsung_accessibility_home;
            } else if (i6 != 4) {
                i11 = R.string.samsung_accessibility_recent;
            } else if (i6 != 64) {
                i11 = 0;
            } else {
                i11 = R.string.samsung_accessibility_back;
            }
            if (i11 != 0) {
                navigationBarKeyButtonView.setContentDescription(navigationBarButtonsLayout.getContext().getResources().getString(i11));
                navigationBarKeyButtonView.setTooltipText(navigationBarKeyButtonView.getContentDescription());
            }
            navigationBarKeyButtonView.setRipple(false);
        }
    }

    private final void setButtonLayoutParams(NavigationBarKeyButtonView navigationBarKeyButtonView) {
        float f10;
        d dVar;
        d dVar2;
        if (this.f7183p) {
            if (this.f7174e == null) {
                return;
            }
            ViewGroup.LayoutParams layoutParams = navigationBarKeyButtonView != null ? navigationBarKeyButtonView.getLayoutParams() : null;
            ViewGroup.MarginLayoutParams marginLayoutParams = layoutParams instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams : null;
            if (marginLayoutParams != null) {
                a aVar = this.f7174e;
                if (aVar == null) {
                    k.Z("dataBinding");
                    throw null;
                }
                TaskbarViewModel taskbarViewModel = aVar.f23799v;
                if (taskbarViewModel == null || (dVar2 = taskbarViewModel.f7260q) == null) {
                    return;
                }
                marginLayoutParams.width = dVar2.L();
                marginLayoutParams.setMarginStart(dVar2.F());
                navigationBarKeyButtonView.setLayoutParams(marginLayoutParams);
                return;
            }
            return;
        }
        if (this.f7174e == null) {
            return;
        }
        ViewGroup.LayoutParams layoutParams2 = navigationBarKeyButtonView != null ? navigationBarKeyButtonView.getLayoutParams() : null;
        ViewGroup.MarginLayoutParams marginLayoutParams2 = layoutParams2 instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams2 : null;
        if (marginLayoutParams2 != null) {
            int i6 = this.f7191y;
            float f11 = 1.0f;
            if (i6 != 1) {
                f10 = i6 != 2 ? 1.0f : this.f7188u;
            } else {
                f10 = this.f7187t;
            }
            if (i6 == 1) {
                f11 = this.f7189v;
            } else if (i6 == 2) {
                f11 = this.w;
            }
            a aVar2 = this.f7174e;
            if (aVar2 == null) {
                k.Z("dataBinding");
                throw null;
            }
            TaskbarViewModel taskbarViewModel2 = aVar2.f23799v;
            if (taskbarViewModel2 != null && (dVar = taskbarViewModel2.f7260q) != null) {
                StateFlow stateFlow = taskbarViewModel2.G;
                marginLayoutParams2.width = (int) ((stateFlow != null && ((Number) stateFlow.getValue()).intValue() == 0 ? dVar.J() : dVar.K()) * f10);
                marginLayoutParams2.setMarginStart((int) (dVar.I() * f11));
            }
            navigationBarKeyButtonView.setLayoutParams(marginLayoutParams2);
        }
    }

    public final void a(Configuration configuration) {
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            if (configuration != null && configuration.semDisplayDeviceType == 5) {
                return;
            }
        }
        if (configuration != null) {
            this.f7182o = configuration.orientation;
            Iterator it = this.f7180m.values().iterator();
            while (it.hasNext()) {
                setButtonLayoutParams((NavigationBarKeyButtonView) it.next());
            }
        }
    }

    public final void b(float f10) {
        this.f7192z = f10;
        for (NavigationBarKeyButtonView navigationBarKeyButtonView : this.f7180m.values()) {
            Drawable background = navigationBarKeyButtonView.getBackground();
            KeyButtonRipple keyButtonRipple = background instanceof KeyButtonRipple ? (KeyButtonRipple) background : null;
            if (keyButtonRipple != null) {
                keyButtonRipple.setDarkIntensity(f10);
            }
            Drawable drawable = navigationBarKeyButtonView.getDrawable();
            LayerDrawable layerDrawable = drawable instanceof LayerDrawable ? (LayerDrawable) drawable : null;
            if (layerDrawable != null) {
                layerDrawable.getDrawable(0).setAlpha((int) ((1.0f - f10) * 255.0f));
                layerDrawable.getDrawable(1).setAlpha((int) (255.0f * f10));
                layerDrawable.invalidateSelf();
            }
        }
    }

    public final void c() {
        long j10 = zl.b.f26454h;
        boolean z2 = (128 & j10) != 0;
        boolean z3 = (256 & j10) != 0;
        boolean z9 = (QuickStepContract.SYSUI_STATE_BACK_DISABLED & j10) != 0;
        boolean z10 = (QuickStepContract.SYSUI_STATE_IME_SHOWING & j10) != 0;
        LinkedHashMap linkedHashMap = this.f7180m;
        NavigationBarKeyButtonView navigationBarKeyButtonView = (NavigationBarKeyButtonView) linkedHashMap.get(4);
        if (navigationBarKeyButtonView != null) {
            navigationBarKeyButtonView.setVisibility(z2 ? 4 : 0);
        }
        NavigationBarKeyButtonView navigationBarKeyButtonView2 = (NavigationBarKeyButtonView) linkedHashMap.get(2);
        if (navigationBarKeyButtonView2 != null) {
            navigationBarKeyButtonView2.setVisibility(z3 ? 4 : 0);
        }
        NavigationBarKeyButtonView navigationBarKeyButtonView3 = (NavigationBarKeyButtonView) linkedHashMap.get(1);
        if (navigationBarKeyButtonView3 != null) {
            navigationBarKeyButtonView3.setVisibility((z9 || z10) ? 8 : 0);
        }
        NavigationBarKeyButtonView navigationBarKeyButtonView4 = (NavigationBarKeyButtonView) linkedHashMap.get(64);
        if (navigationBarKeyButtonView4 != null) {
            navigationBarKeyButtonView4.setVisibility(z10 ? 0 : 8);
        }
        Iterator it = this.f7185r.iterator();
        while (it.hasNext()) {
            NavigationBarKeyButtonView navigationBarKeyButtonView5 = (NavigationBarKeyButtonView) linkedHashMap.get(Integer.valueOf(((Number) it.next()).intValue()));
            if (navigationBarKeyButtonView5 != null) {
                navigationBarKeyButtonView5.setVisibility((z2 || z3) ? 4 : 0);
            }
        }
        m mVar = this.f7178k;
        if (mVar != null) {
            mVar.f25543h = (j10 & 1) != 0;
        } else {
            k.Z("taskbarNavButtonController");
            throw null;
        }
    }

    public final void d(HoneyPot honeyPot, TaskbarTips taskbarTips, TaskbarRecentTips taskbarRecentTips, VibratorUtil vibratorUtil, m mVar, b bVar) {
        k.m(honeyPot, "honeyPot");
        k.m(vibratorUtil, "vibratorUtil");
        k.m(mVar, "taskbarNavButtonController");
        k.m(bVar, "taskbarIconResourceMapper");
        this.f7175h = taskbarTips;
        this.f7176i = taskbarRecentTips;
        this.f7177j = vibratorUtil;
        this.f7178k = mVar;
        this.f7179l = bVar;
    }

    public final void e(boolean z2) {
        Iterator it = this.f7180m.values().iterator();
        while (it.hasNext()) {
            ((NavigationBarKeyButtonView) it.next()).setGesture(z2);
        }
    }

    public final void f() {
        if (this.f7186s) {
            return;
        }
        removeAllViews();
        boolean z2 = this.f7181n;
        List listQ0 = this.f7184q;
        if (!z2) {
            listQ0 = nm.m.Q0(listQ0);
        }
        int i6 = 128;
        int i10 = 0;
        for (boolean z3 : this.f7190x) {
            LinkedHashMap linkedHashMap = this.f7180m;
            if (z3) {
                NavigationBarKeyButtonView navigationBarKeyButtonView = (NavigationBarKeyButtonView) linkedHashMap.get(Integer.valueOf(i6));
                if (navigationBarKeyButtonView != null) {
                    addView(navigationBarKeyButtonView);
                    setButtonLayoutParams(navigationBarKeyButtonView);
                }
                i6 *= 2;
            } else if (i10 < listQ0.size()) {
                if (((Number) listQ0.get(i10)).intValue() != 64) {
                    if (linkedHashMap.get(listQ0.get(i10)) == null) {
                        g(this, ((Number) listQ0.get(i10)).intValue());
                    }
                    NavigationBarKeyButtonView navigationBarKeyButtonView2 = (NavigationBarKeyButtonView) linkedHashMap.get(listQ0.get(i10));
                    if (navigationBarKeyButtonView2 != null) {
                        addView(navigationBarKeyButtonView2);
                        setButtonLayoutParams(navigationBarKeyButtonView2);
                        if (((Number) listQ0.get(i10)).intValue() == 1) {
                            if (linkedHashMap.get(64) == null) {
                                g(this, 64);
                            }
                            NavigationBarKeyButtonView navigationBarKeyButtonView3 = (NavigationBarKeyButtonView) linkedHashMap.get(64);
                            if (navigationBarKeyButtonView3 != null) {
                                addView(navigationBarKeyButtonView3);
                                setButtonLayoutParams(navigationBarKeyButtonView3);
                            }
                        }
                    }
                }
                i10++;
            }
        }
        c();
        b(this.f7192z);
    }

    public final List<Integer> getButtonOrder() {
        return this.f7184q;
    }

    public final int getDirection() {
        return this.f7182o;
    }

    public final int getExtraButtonCnt() {
        return this.f7191y;
    }

    public final float getExtraButtonOneGap() {
        return this.f7189v;
    }

    public final float getExtraButtonOneRatio() {
        return this.f7187t;
    }

    public final boolean[] getExtraButtonPos() {
        return this.f7190x;
    }

    public final float getExtraButtonTwoGap() {
        return this.w;
    }

    public final float getExtraButtonTwoRatio() {
        return this.f7188u;
    }

    public final List<Integer> getExtraButtons() {
        return this.f7185r;
    }

    public final boolean getHardKeyTablet() {
        return this.f7186s;
    }

    public final float getLastDarkIntensity() {
        return this.f7192z;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        a aVar = (a) DataBindingUtil.findBinding(this);
        if (aVar != null) {
            this.f7174e = aVar;
        }
    }

    public final void setButtonOrderDefault(boolean z2) {
        this.f7181n = z2;
    }

    public final void setDirection(int i6) {
        this.f7182o = i6;
    }

    public final void setDocked(boolean z2) {
        this.f7183p = z2;
    }

    public final void setDockedTaskbarValue(boolean z2) {
        this.f7183p = z2;
    }

    public final void setExtraButtonCnt(int i6) {
        this.f7191y = i6;
    }

    public final void setExtraButtonPos(boolean[] zArr) {
        k.m(zArr, "<set-?>");
        this.f7190x = zArr;
    }

    public final void setGesture(boolean z2) {
    }

    public final void setGestureHint(boolean z2) {
    }

    public final void setLastDarkIntensity(float f10) {
        this.f7192z = f10;
    }
}
