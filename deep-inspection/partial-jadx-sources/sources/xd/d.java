package xd;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.android.systemui.navigationbar.BasicRuneWrapper;
import com.android.systemui.navigationbar.buttons.KeyButtonRipple;
import com.android.systemui.shared.rotation.FloatingRotationButton;
import com.android.systemui.shared.rotation.RotationButtonController;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.NaviMode;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.tips.TaskbarRecentTips;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarKeyButtonView;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import com.sec.android.app.launcher.R;
import java.util.Iterator;
import java.util.LinkedHashMap;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class d implements LogTag {
    public boolean A;
    public boolean B;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f25448e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f25449h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final n8.e f25450i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ud.a f25451j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final FrameLayout f25452k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final FrameLayout f25453l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final FrameLayout f25454m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f25455n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public TaskbarTips f25456o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public TaskbarRecentTips f25457p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public VibratorUtil f25458q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public m f25459r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public td.b f25460s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public x0 f25461t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final RotationButtonController f25462u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public i f25463v;
    public FloatingRotationButton w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final LinkedHashMap f25464x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public float f25465y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f25466z;

    public d(Context context, CoroutineScope coroutineScope, n8.e eVar, ud.a aVar, FrameLayout frameLayout, FrameLayout frameLayout2, FrameLayout frameLayout3, FrameLayout frameLayout4) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "honeyPotScope");
        gi.k.m(eVar, "navigationModeSource");
        this.f25448e = context;
        this.f25449h = coroutineScope;
        this.f25450i = eVar;
        this.f25451j = aVar;
        this.f25452k = frameLayout;
        this.f25453l = frameLayout2;
        this.f25454m = frameLayout4;
        this.f25455n = "NavigationBarContextualLayout";
        this.f25464x = new LinkedHashMap();
        this.f25466z = true;
        this.B = eVar.f18107m.getValue() != NaviMode.THREE_BUTTON;
        RotationButtonController rotationButtonController = new RotationButtonController(context, context.getColor(R.color.taskbar_nav_icon_light_color), context.getColor(R.color.taskbar_nav_icon_dark_color), R.drawable.ic_sysbar_rotate_button_ccw_start_0, R.drawable.ic_sysbar_rotate_button_ccw_start_90, R.drawable.ic_sysbar_rotate_button_cw_start_0, R.drawable.ic_sysbar_rotate_button_cw_start_90, new z4.a(4, this));
        this.f25462u = rotationButtonController;
        td.c cVar = td.c.f23038i;
        if (cVar == null) {
            cVar = new td.c();
            td.c.f23038i = cVar;
        }
        rotationButtonController.setDependencies(cVar, R.drawable.ic_samsung_sysbar_rotate_button, R.style.SamsungRotateButtonCWStart0, R.style.SamsungRotateButtonCCWStart0, R.style.SamsungRotateButtonCWStart90, R.style.SamsungRotateButtonCCWStart90, R.style.SamsungRotateButtonCWDegree180, R.style.SamsungRotateButtonCCWDegree180);
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new b(this, null), 3, null);
    }

    public static boolean d(FrameLayout frameLayout) {
        Iterator it = k9.a.B(frameLayout).iterator();
        while (it.hasNext()) {
            if (((View) it.next()).getVisibility() == 0) {
                return true;
            }
        }
        return false;
    }

    public final void a() {
        LinkedHashMap linkedHashMap = this.f25464x;
        Integer numValueOf = Integer.valueOf(AppTransitionParams.TransitionParams.FLAG_SCALE);
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(this.f25448e);
        ViewGroup viewGroup = this.f25452k;
        View viewInflate = layoutInflaterFrom.inflate(R.layout.layout_taskbar_contextual_button, viewGroup, false);
        gi.k.k(viewInflate, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarKeyButtonView");
        linkedHashMap.putIfAbsent(numValueOf, (NavigationBarKeyButtonView) viewInflate);
        NavigationBarKeyButtonView navigationBarKeyButtonView = (NavigationBarKeyButtonView) linkedHashMap.get(numValueOf);
        if (navigationBarKeyButtonView != null) {
            td.b bVar = this.f25460s;
            if (bVar == null) {
                gi.k.Z("taskbarIconResourceMapper");
                throw null;
            }
            Drawable drawableA = bVar.a("pin");
            TaskbarTips taskbarTips = this.f25456o;
            if (taskbarTips == null) {
                gi.k.Z("taskbarTips");
                throw null;
            }
            TaskbarRecentTips taskbarRecentTips = this.f25457p;
            if (taskbarRecentTips == null) {
                gi.k.Z("taskbarRecentTips");
                throw null;
            }
            VibratorUtil vibratorUtil = this.f25458q;
            if (vibratorUtil == null) {
                gi.k.Z("vibratorUtil");
                throw null;
            }
            m mVar = this.f25459r;
            if (mVar == null) {
                gi.k.Z("taskbarNavButtonController");
                throw null;
            }
            navigationBarKeyButtonView.b(AppTransitionParams.TransitionParams.FLAG_SCALE, drawableA, 0, 0, taskbarTips, taskbarRecentTips, vibratorUtil, mVar);
            viewGroup.addView(navigationBarKeyButtonView);
        }
    }

    public final void b(NavigationBarKeyButtonView navigationBarKeyButtonView) {
        TaskbarViewModel taskbarViewModel;
        vd.d dVar;
        gi.k.m(navigationBarKeyButtonView, "button");
        ViewGroup.LayoutParams layoutParams = navigationBarKeyButtonView.getLayoutParams();
        ViewGroup.MarginLayoutParams marginLayoutParams = layoutParams instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams : null;
        if (marginLayoutParams == null || (taskbarViewModel = this.f25451j.f23799v) == null || (dVar = taskbarViewModel.f7260q) == null) {
            return;
        }
        marginLayoutParams.width = ((Number) dVar.N().getValue()).intValue();
        navigationBarKeyButtonView.requestLayout();
    }

    public final void c(i iVar) {
        TaskbarViewModel taskbarViewModel;
        vd.d dVar;
        ImageView imageView = iVar.f25512i;
        ViewGroup.LayoutParams layoutParams = imageView.getLayoutParams();
        ViewGroup.MarginLayoutParams marginLayoutParams = layoutParams instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams : null;
        if (marginLayoutParams == null || (taskbarViewModel = this.f25451j.f23799v) == null || (dVar = taskbarViewModel.f7260q) == null) {
            return;
        }
        marginLayoutParams.width = ((Number) dVar.N().getValue()).intValue();
        imageView.requestLayout();
    }

    public final void e(Configuration configuration) {
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            Integer numValueOf = configuration != null ? Integer.valueOf(configuration.semDisplayDeviceType) : null;
            RotationButtonController rotationButtonController = this.f25462u;
            if (numValueOf == null || numValueOf.intValue() != 0) {
                rotationButtonController.unregisterListeners();
                return;
            }
            rotationButtonController.registerListeners(true);
        }
        if (configuration != null) {
            Iterator it = this.f25464x.values().iterator();
            while (it.hasNext()) {
                b((NavigationBarKeyButtonView) it.next());
            }
            i iVar = this.f25463v;
            if (iVar != null) {
                c(iVar);
            }
        }
    }

    public final void f(float f10) {
        this.f25465y = f10;
        for (NavigationBarKeyButtonView navigationBarKeyButtonView : this.f25464x.values()) {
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

    public final void g() {
        long j10 = zl.b.f26454h;
        boolean z2 = (16 & j10) != 0;
        boolean z3 = (8 & j10) != 0;
        boolean z9 = (QuickStepContract.SYSUI_STATE_IME_SHOWING & j10) != 0;
        i iVar = this.f25463v;
        boolean z10 = iVar != null ? iVar.f25517n : false;
        boolean z11 = z9 && !z10 && !z3 && (((j10 & QuickStepContract.SYSUI_STATE_IME_SWITCHER_SHOWING) > 0L ? 1 : ((j10 & QuickStepContract.SYSUI_STATE_IME_SWITCHER_SHOWING) == 0L ? 0 : -1)) != 0);
        boolean z12 = this.B;
        LinkedHashMap linkedHashMap = this.f25464x;
        if (z12) {
            NavigationBarKeyButtonView navigationBarKeyButtonView = (NavigationBarKeyButtonView) linkedHashMap.get(64);
            if (navigationBarKeyButtonView != null) {
                navigationBarKeyButtonView.setVisibility((z9 && this.f25466z) ? 0 : 4);
            }
            NavigationBarKeyButtonView navigationBarKeyButtonView2 = (NavigationBarKeyButtonView) linkedHashMap.get(8);
            if (navigationBarKeyButtonView2 != null) {
                navigationBarKeyButtonView2.setVisibility(z11 ? 0 : 4);
            }
            NavigationBarKeyButtonView navigationBarKeyButtonView3 = (NavigationBarKeyButtonView) linkedHashMap.get(16);
            if (navigationBarKeyButtonView3 == null) {
                return;
            }
            navigationBarKeyButtonView3.setVisibility(4);
            return;
        }
        NavigationBarKeyButtonView navigationBarKeyButtonView4 = (NavigationBarKeyButtonView) linkedHashMap.get(16);
        if (navigationBarKeyButtonView4 != null) {
            navigationBarKeyButtonView4.setVisibility((z10 || !z2) ? 4 : 0);
        }
        NavigationBarKeyButtonView navigationBarKeyButtonView5 = (NavigationBarKeyButtonView) linkedHashMap.get(8);
        if (navigationBarKeyButtonView5 != null) {
            navigationBarKeyButtonView5.setVisibility(z11 ? 0 : 4);
        }
        NavigationBarKeyButtonView navigationBarKeyButtonView6 = (NavigationBarKeyButtonView) linkedHashMap.get(Integer.valueOf(AppTransitionParams.TransitionParams.FLAG_SCALE));
        if (navigationBarKeyButtonView6 != null) {
            x0 x0Var = this.f25461t;
            if (x0Var != null) {
                navigationBarKeyButtonView6.setVisibility(x0Var.c(0) != null ? 4 : 0);
            } else {
                gi.k.Z("taskbarRemoteViewManager");
                throw null;
            }
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f25455n;
    }

    public final void h(HoneyPot honeyPot, TaskbarTips taskbarTips, TaskbarRecentTips taskbarRecentTips, VibratorUtil vibratorUtil, m mVar, td.b bVar, x0 x0Var) {
        gi.k.m(honeyPot, "honeyPot");
        gi.k.m(vibratorUtil, "vibratorUtil");
        gi.k.m(mVar, "taskbarNavButtonController");
        gi.k.m(bVar, "taskbarIconResourceMapper");
        gi.k.m(x0Var, "taskbarRemoteViewManager");
        this.f25456o = taskbarTips;
        this.f25457p = taskbarRecentTips;
        this.f25458q = vibratorUtil;
        this.f25459r = mVar;
        this.f25460s = bVar;
        this.f25461t = x0Var;
    }

    public final boolean i(boolean z2) {
        if (!this.B) {
            return z2 ? d(this.f25452k) : d(this.f25453l);
        }
        x0 x0Var = this.f25461t;
        if (x0Var != null) {
            return (x0Var.f25600d && x0Var.d()) ? false : true;
        }
        gi.k.Z("taskbarRemoteViewManager");
        throw null;
    }

    public final void j(FrameLayout frameLayout, int i6, Drawable drawable, int i10, int i11) {
        LinkedHashMap linkedHashMap = this.f25464x;
        Integer numValueOf = Integer.valueOf(i6);
        View viewInflate = LayoutInflater.from(this.f25448e).inflate(R.layout.layout_taskbar_contextual_button, (ViewGroup) frameLayout, false);
        gi.k.k(viewInflate, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarKeyButtonView");
        linkedHashMap.putIfAbsent(numValueOf, (NavigationBarKeyButtonView) viewInflate);
        NavigationBarKeyButtonView navigationBarKeyButtonView = (NavigationBarKeyButtonView) linkedHashMap.get(Integer.valueOf(i6));
        if (navigationBarKeyButtonView != null) {
            frameLayout.addView(navigationBarKeyButtonView);
            TaskbarTips taskbarTips = this.f25456o;
            if (taskbarTips == null) {
                gi.k.Z("taskbarTips");
                throw null;
            }
            TaskbarRecentTips taskbarRecentTips = this.f25457p;
            if (taskbarRecentTips == null) {
                gi.k.Z("taskbarRecentTips");
                throw null;
            }
            VibratorUtil vibratorUtil = this.f25458q;
            if (vibratorUtil == null) {
                gi.k.Z("vibratorUtil");
                throw null;
            }
            m mVar = this.f25459r;
            if (mVar == null) {
                gi.k.Z("taskbarNavButtonController");
                throw null;
            }
            navigationBarKeyButtonView.b(i6, drawable, i10, i11, taskbarTips, taskbarRecentTips, vibratorUtil, mVar);
            navigationBarKeyButtonView.setFocusable(1);
            navigationBarKeyButtonView.setRipple(true);
        }
    }

    public final void k() {
        StateFlow stateFlow;
        this.f25452k.removeAllViews();
        FrameLayout frameLayout = this.f25453l;
        frameLayout.removeAllViews();
        FrameLayout frameLayout2 = this.f25452k;
        td.b bVar = this.f25460s;
        if (bVar == null) {
            gi.k.Z("taskbarIconResourceMapper");
            throw null;
        }
        j(frameLayout2, 8, bVar.a("TYPE_IME"), 0, R.string.samsung_accessibility_ime);
        if (this.B) {
            FrameLayout frameLayout3 = this.f25453l;
            td.b bVar2 = this.f25460s;
            if (bVar2 == null) {
                gi.k.Z("taskbarIconResourceMapper");
                throw null;
            }
            j(frameLayout3, 64, bVar2.a("TYPE_BACK_ALT"), 4, R.string.samsung_accessibility_back);
        }
        FrameLayout frameLayout4 = this.f25453l;
        td.b bVar3 = this.f25460s;
        if (bVar3 == null) {
            gi.k.Z("taskbarIconResourceMapper");
            throw null;
        }
        j(frameLayout4, 16, bVar3.a("TYPE_A11Y"), 0, R.string.samsung_accessibility_shortcut);
        TaskbarViewModel taskbarViewModel = this.f25451j.f23799v;
        boolean z2 = (taskbarViewModel == null || (stateFlow = taskbarViewModel.K) == null || ((Number) stateFlow.getValue()).intValue() != 1) ? false : true;
        RotationButtonController rotationButtonController = this.f25462u;
        if (z2) {
            if (this.w == null) {
                this.w = new FloatingRotationButton(this.f25448e, R.string.accessibility_rotate_button, R.layout.layout_floating_rotation_suggestion, R.id.rotate_suggestion, R.dimen.floating_rotation_button_min_margin, R.dimen.rounded_corner_content_padding, R.dimen.floating_rotation_button_taskbar_left_margin, R.dimen.floating_rotation_button_taskbar_bottom_margin, R.dimen.floating_rotation_button_diameter, R.dimen.key_button_ripple_max_width, R.bool.floating_rotation_button_position_left);
            }
            FloatingRotationButton floatingRotationButton = this.w;
            if (floatingRotationButton != null) {
                floatingRotationButton.setDependencies(R.dimen.samsung_floating_rotation_button_bottom_margin, R.dimen.samsung_floating_rotation_button_diameter, R.drawable.samsung_hidden_visual_cue_rotate_btn);
            }
            BasicRuneWrapper.NAVBAR_ENABLED = true;
            rotationButtonController.setRotationButton(this.w, new c());
        } else {
            if (this.f25463v == null) {
                View viewInflate = LayoutInflater.from(this.f25448e).inflate(R.layout.layout_rotation_suggestion, (ViewGroup) frameLayout, false);
                gi.k.k(viewInflate, "null cannot be cast to non-null type android.widget.ImageView");
                this.f25463v = new i(this, this.f25448e, this.f25462u, (ImageView) viewInflate, this.f25453l, this.f25454m);
            }
            i iVar = this.f25463v;
            if (iVar != null) {
                rotationButtonController.setRotationButton(iVar, null);
                rotationButtonController.onNavigationBarWindowVisibilityChange(true);
            }
            i iVar2 = this.f25463v;
            frameLayout.addView(iVar2 != null ? iVar2.f25512i : null);
        }
        rotationButtonController.init();
        Iterator it = this.f25464x.values().iterator();
        while (it.hasNext()) {
            b((NavigationBarKeyButtonView) it.next());
        }
        i iVar3 = this.f25463v;
        if (iVar3 != null) {
            c(iVar3);
        }
        if (this.A && !this.B) {
            a();
        }
        g();
    }
}
