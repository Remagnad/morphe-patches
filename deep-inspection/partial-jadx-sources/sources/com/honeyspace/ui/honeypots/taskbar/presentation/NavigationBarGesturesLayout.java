package com.honeyspace.ui.honeypots.taskbar.presentation;

import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.Display;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingUtil;
import com.android.systemui.shared.navigationbar.RegionSamplingHelper;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import com.sec.android.app.launcher.R;
import gi.k;
import hc.c;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CancellationException;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CompletableJob;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.ExecutorsKt;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.SupervisorKt;
import kotlinx.coroutines.flow.StateFlow;
import td.b;
import ud.a;
import vd.d;
import xd.e;
import xd.f;
import xd.m;

/* JADX INFO: loaded from: classes2.dex */
public final class NavigationBarGesturesLayout extends FrameLayout implements LogTag {
    public static final /* synthetic */ int D = 0;
    public CompletableJob A;
    public CompletableJob B;
    public CompletableJob C;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f7193e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ValueAnimator f7194h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f7195i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f7196j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f7197k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f7198l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f7199m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ArrayList f7200n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public AnimatorSet f7201o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f7202p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f7203q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f7204r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f7205s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f7206t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final String f7207u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public a f7208v;
    public b w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final c f7209x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public RegionSamplingHelper f7210y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f7211z;

    static {
        int iMax = Math.max(Runtime.getRuntime().availableProcessors(), 2);
        new ThreadPoolExecutor(iMax, iMax, 1L, TimeUnit.SECONDS, new LinkedBlockingQueue());
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public NavigationBarGesturesLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7193e = new ArrayList();
        this.f7194h = new ValueAnimator();
        this.f7195i = -1.0f;
        this.f7198l = 1.0f;
        this.f7199m = true;
        this.f7200n = uh.a.Q(4, 2, 1);
        this.f7207u = "NavigationBarGesturesLayout";
        this.f7209x = new c(15, this);
        this.f7211z = -1;
        this.A = SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null);
        this.B = SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null);
        this.C = SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null);
    }

    public static void a(NavigationBarGesturesLayout navigationBarGesturesLayout, ValueAnimator valueAnimator) {
        k.m(navigationBarGesturesLayout, "this$0");
        k.m(valueAnimator, "anim");
        Object animatedValue = valueAnimator.getAnimatedValue();
        k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        navigationBarGesturesLayout.setDarkIntensity(((Float) animatedValue).floatValue());
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0029  */
    public static final void f(NavigationBarGesturesLayout navigationBarGesturesLayout) {
        boolean z2;
        StateFlow stateFlow;
        navigationBarGesturesLayout.getClass();
        LogTagBuildersKt.info(navigationBarGesturesLayout, "updateSampledRegion");
        RegionSamplingHelper regionSamplingHelper = navigationBarGesturesLayout.f7210y;
        if (regionSamplingHelper != null) {
            regionSamplingHelper.stop();
        }
        a aVar = navigationBarGesturesLayout.f7208v;
        if (aVar == null) {
            k.Z("dataBinding");
            throw null;
        }
        TaskbarViewModel taskbarViewModel = aVar.f23799v;
        if (taskbarViewModel != null && (stateFlow = taskbarViewModel.I) != null) {
            z2 = ((Number) stateFlow.getValue()).intValue() == 1;
        }
        RegionSamplingHelper regionSamplingHelper2 = navigationBarGesturesLayout.f7210y;
        if (regionSamplingHelper2 != null) {
            regionSamplingHelper2.setWindowVisible(z2);
        }
        RegionSamplingHelper regionSamplingHelper3 = navigationBarGesturesLayout.f7210y;
        if (regionSamplingHelper3 != null) {
            regionSamplingHelper3.start(navigationBarGesturesLayout.h());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int getDefaultGestureHintWidth() {
        return getContext().getResources().getDimensionPixelSize(R.dimen.navbar_side_and_bottom_gesture_default_width);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final float getDragArea() {
        if (this.f7202p == 1) {
            return ((Number) this.f7209x.mo181invoke()).intValue() == 0 ? k(210.0f) : k(105.0f);
        }
        return k(50.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final float getMaxDragArea() {
        if (this.f7202p == 1) {
            return ((Number) this.f7209x.mo181invoke()).intValue() == 0 ? k(17.0f) : k(8.5f);
        }
        return k(4.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final float getMaxScale() {
        if (this.f7202p == 1) {
            return ((Number) this.f7209x.mo181invoke()).intValue() == 0 ? 1.16f : 1.1f;
        }
        return 1.0f;
    }

    private final void setBottomGestureGapLayout(View view) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
        a aVar = this.f7208v;
        if (aVar == null) {
            k.Z("dataBinding");
            throw null;
        }
        TaskbarViewModel taskbarViewModel = aVar.f23799v;
        d dVar = taskbarViewModel != null ? taskbarViewModel.f7260q : null;
        k.j(dVar);
        marginLayoutParams.width = dVar.D();
        view.requestLayout();
    }

    private final void setBottomGestureHintLayout(View view) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
        a aVar = this.f7208v;
        if (aVar == null) {
            k.Z("dataBinding");
            throw null;
        }
        TaskbarViewModel taskbarViewModel = aVar.f23799v;
        d dVar = taskbarViewModel != null ? taskbarViewModel.f7260q : null;
        k.j(dVar);
        marginLayoutParams.width = dVar.C();
        view.requestLayout();
    }

    private final void setDarkIntensity(float f10) {
        Iterator it = this.f7193e.iterator();
        while (it.hasNext()) {
            LayerDrawable layerDrawable = (LayerDrawable) ((ImageView) it.next()).getDrawable();
            Drawable drawable = layerDrawable != null ? layerDrawable.getDrawable(0) : null;
            if (drawable != null) {
                drawable.setAlpha((int) ((1 - f10) * 255.0f));
            }
            Drawable drawable2 = layerDrawable != null ? layerDrawable.getDrawable(1) : null;
            if (drawable2 != null) {
                drawable2.setAlpha((int) (255.0f * f10));
            }
            if (layerDrawable != null) {
                layerDrawable.invalidateSelf();
            }
        }
    }

    public final void g() {
        if (this.C.isActive()) {
            Job.DefaultImpls.cancel$default((Job) this.C, (CancellationException) null, 1, (Object) null);
            this.C = SupervisorKt.SupervisorJob$default((Job) null, 1, (Object) null);
        }
        BuildersKt__Builders_commonKt.launch$default(CoroutineScopeKt.CoroutineScope(Dispatchers.getMain().plus(this.C)), null, null, new e(this, null), 3, null);
    }

    public final CompletableJob getActionMoveJob() {
        return this.B;
    }

    public final CompletableJob getApplyGestureJob() {
        return this.C;
    }

    public final int getDirection() {
        return this.f7211z;
    }

    public final List<ImageView> getHandleList() {
        return this.f7193e;
    }

    public final float getLastTargetFloat() {
        return this.f7195i;
    }

    public final int getOffsetX() {
        return this.f7196j;
    }

    public final int getOffsetY() {
        return this.f7197k;
    }

    public final boolean getOrderCache() {
        return this.f7199m;
    }

    public final RegionSamplingHelper getRegionSamplingHelper() {
        return this.f7210y;
    }

    public final CompletableJob getResetVIJob() {
        return this.A;
    }

    public final float getScale() {
        return this.f7198l;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7207u;
    }

    public final ValueAnimator getTintAnimator() {
        return this.f7194h;
    }

    public final Rect h() {
        int[] iArr = new int[2];
        Point point = new Point();
        a aVar = this.f7208v;
        if (aVar == null) {
            k.Z("dataBinding");
            throw null;
        }
        LinearLayout linearLayout = aVar.f23787j;
        linearLayout.getLocationOnScreen(iArr);
        Display display = linearLayout.getContext().getDisplay();
        k.j(display);
        display.getRealSize(point);
        Rect rect = new Rect(iArr[0], point.y - linearLayout.getHeight(), linearLayout.getWidth() + iArr[0], point.y);
        Rect rect2 = new Rect();
        float f10 = rect.left;
        float f11 = this.f7198l;
        float f12 = this.f7196j;
        rect2.left = (int) ((f10 * f11) + f12);
        float f13 = rect.top * f11;
        float f14 = this.f7197k;
        rect2.top = (int) (f13 + f14);
        rect2.right = (int) ((rect.right * f11) + f12);
        rect2.bottom = (int) ((rect.bottom * f11) + f14);
        LogTagBuildersKt.info(this, "computeSamplingBounds() - " + rect2);
        return rect2;
    }

    public final void i() {
        a aVar = this.f7208v;
        if (aVar == null) {
            k.Z("dataBinding");
            throw null;
        }
        RegionSamplingHelper regionSamplingHelper = new RegionSamplingHelper(aVar.f23787j, new f(this), ExecutorsKt.asExecutor(Dispatchers.getMain()), ExecutorsKt.asExecutor(Dispatchers.getDefault()));
        this.f7210y = regionSamplingHelper;
        td.c cVar = td.c.f23038i;
        if (cVar == null) {
            cVar = new td.c();
            td.c.f23038i = cVar;
        }
        regionSamplingHelper.setDependency(cVar);
    }

    public final void j(Configuration configuration) {
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            boolean z2 = false;
            if (configuration != null && configuration.semDisplayDeviceType == 5) {
                z2 = true;
            }
            if (z2) {
                return;
            }
        }
        if (configuration != null) {
            this.f7211z = configuration.orientation;
            if (this.f7208v != null) {
                i();
                p();
            }
        }
    }

    public final float k(float f10) {
        Resources resources = getContext().getResources();
        return TypedValue.applyDimension(1, f10, resources != null ? resources.getDisplayMetrics() : null);
    }

    public final void l(HoneyPot honeyPot, TaskbarTips taskbarTips, VibratorUtil vibratorUtil, m mVar, b bVar) {
        k.m(honeyPot, "honeyPot");
        k.m(vibratorUtil, "vibratorUtil");
        k.m(mVar, "taskbarNavButtonController");
        k.m(bVar, "taskbarIconResourceMapper");
        this.w = bVar;
    }

    public final void m(int i6, ImageView imageView) {
        ViewGroup.LayoutParams layoutParams = imageView.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams");
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
        if (i6 == 0) {
            a aVar = this.f7208v;
            if (aVar == null) {
                k.Z("dataBinding");
                throw null;
            }
            TaskbarViewModel taskbarViewModel = aVar.f23799v;
            d dVar = taskbarViewModel != null ? taskbarViewModel.f7260q : null;
            k.j(dVar);
            i6 = dVar.E();
        }
        marginLayoutParams.width = i6;
        imageView.requestLayout();
    }

    public final void n() {
        a aVar = this.f7208v;
        if (aVar == null) {
            k.Z("dataBinding");
            throw null;
        }
        TaskbarViewModel taskbarViewModel = aVar.f23799v;
        if (taskbarViewModel != null) {
            if (((Number) taskbarViewModel.K.getValue()).intValue() != 1) {
                return;
            }
            a aVar2 = this.f7208v;
            if (aVar2 == null) {
                k.Z("dataBinding");
                throw null;
            }
            int iIntValue = ((Number) taskbarViewModel.M.getValue()).intValue();
            LinearLayout linearLayout = aVar2.f23787j;
            if (iIntValue != 0) {
                o(linearLayout.getChildAt(0), this.f7204r && this.f7205s);
                return;
            }
            ArrayList arrayList = this.f7200n;
            o(linearLayout.getChildAt(arrayList.indexOf(4) * 2), this.f7204r);
            o(linearLayout.getChildAt(arrayList.indexOf(2) * 2), this.f7205s);
            o(linearLayout.getChildAt(arrayList.indexOf(1) * 2), this.f7206t);
        }
    }

    /* JADX WARN: Code duplicated, block: B:13:0x001e  */
    public final void o(View view, boolean z2) {
        boolean z3;
        StateFlow stateFlow;
        if (view == null) {
            return;
        }
        a aVar = this.f7208v;
        if (aVar == null) {
            k.Z("dataBinding");
            throw null;
        }
        TaskbarViewModel taskbarViewModel = aVar.f23799v;
        if (taskbarViewModel != null && (stateFlow = taskbarViewModel.I) != null) {
            z3 = ((Number) stateFlow.getValue()).intValue() == 1;
        }
        view.setVisibility((!z3 || this.f7203q || z2) ? 4 : 0);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        a aVar = (a) DataBindingUtil.findBinding(this);
        if (aVar != null) {
            this.f7208v = aVar;
            i();
        }
    }

    public final void p() {
        StateFlow stateFlow;
        StateFlow stateFlow2;
        StateFlow stateFlow3;
        StateFlow stateFlow4;
        a aVar = this.f7208v;
        if (aVar == null) {
            return;
        }
        TaskbarViewModel taskbarViewModel = aVar.f23799v;
        Integer num = (taskbarViewModel == null || (stateFlow4 = taskbarViewModel.O) == null) ? null : (Integer) stateFlow4.getValue();
        boolean z2 = num != null && num.intValue() == 0;
        if (this.f7199m != z2) {
            this.f7199m = z2;
            ArrayList arrayList = this.f7200n;
            k.m(arrayList, "<this>");
            Collections.reverse(arrayList);
        }
        a aVar2 = this.f7208v;
        if (aVar2 == null) {
            k.Z("dataBinding");
            throw null;
        }
        aVar2.f23787j.getLayoutParams().height = getContext().getResources().getDimensionPixelSize(R.dimen.navbar_gesture_handle_height);
        ArrayList arrayList2 = this.f7193e;
        arrayList2.clear();
        a aVar3 = this.f7208v;
        if (aVar3 == null) {
            k.Z("dataBinding");
            throw null;
        }
        TaskbarViewModel taskbarViewModel2 = aVar3.f23799v;
        boolean z3 = (taskbarViewModel2 == null || (stateFlow3 = taskbarViewModel2.K) == null || ((Number) stateFlow3.getValue()).intValue() != 1) ? false : true;
        NavigationBarGesturesLayout navigationBarGesturesLayout = aVar3.f23791n;
        if (z3) {
            navigationBarGesturesLayout.setVisibility(0);
            aVar3.f23787j.removeAllViews();
            TaskbarViewModel taskbarViewModel3 = aVar3.f23799v;
            Integer num2 = (taskbarViewModel3 == null || (stateFlow = taskbarViewModel3.M) == null) ? null : (Integer) stateFlow.getValue();
            k.j(num2);
            if (num2.intValue() == 0) {
                for (int i6 = 0; i6 < 3; i6++) {
                    LayoutInflater layoutInflaterFrom = LayoutInflater.from(getContext());
                    a aVar4 = this.f7208v;
                    if (aVar4 == null) {
                        k.Z("dataBinding");
                        throw null;
                    }
                    View viewInflate = layoutInflaterFrom.inflate(R.layout.layout_taskbar_bottom_gesture_handle, (ViewGroup) aVar4.f23787j, false);
                    k.k(viewInflate, "null cannot be cast to non-null type android.widget.ImageView");
                    ImageView imageView = (ImageView) viewInflate;
                    setBottomGestureHintLayout(imageView);
                    arrayList2.add(imageView);
                    a aVar5 = this.f7208v;
                    if (aVar5 == null) {
                        k.Z("dataBinding");
                        throw null;
                    }
                    aVar5.f23787j.addView(imageView);
                    if (i6 < 2) {
                        LayoutInflater layoutInflaterFrom2 = LayoutInflater.from(getContext());
                        a aVar6 = this.f7208v;
                        if (aVar6 == null) {
                            k.Z("dataBinding");
                            throw null;
                        }
                        View viewInflate2 = layoutInflaterFrom2.inflate(R.layout.layout_taskbar_bottom_gesture_gap, (ViewGroup) aVar6.f23787j, false);
                        k.l(viewInflate2, "gap");
                        setBottomGestureGapLayout(viewInflate2);
                        a aVar7 = this.f7208v;
                        if (aVar7 == null) {
                            k.Z("dataBinding");
                            throw null;
                        }
                        aVar7.f23787j.addView(viewInflate2);
                    }
                }
            } else {
                LayoutInflater layoutInflaterFrom3 = LayoutInflater.from(getContext());
                a aVar8 = this.f7208v;
                if (aVar8 == null) {
                    k.Z("dataBinding");
                    throw null;
                }
                View viewInflate3 = layoutInflaterFrom3.inflate(R.layout.layout_taskbar_bottom_gesture_handle, (ViewGroup) aVar8.f23787j, false);
                k.k(viewInflate3, "null cannot be cast to non-null type android.widget.ImageView");
                ImageView imageView2 = (ImageView) viewInflate3;
                m(0, imageView2);
                arrayList2.add(imageView2);
                a aVar9 = this.f7208v;
                if (aVar9 == null) {
                    k.Z("dataBinding");
                    throw null;
                }
                aVar9.f23787j.addView(imageView2);
            }
            n();
            g();
        } else {
            navigationBarGesturesLayout.setVisibility(8);
            RegionSamplingHelper regionSamplingHelper = this.f7210y;
            if (regionSamplingHelper != null) {
                regionSamplingHelper.stop();
            }
        }
        TaskbarViewModel taskbarViewModel4 = aVar3.f23799v;
        this.f7202p = (taskbarViewModel4 == null || (stateFlow2 = taskbarViewModel4.M) == null || ((Number) stateFlow2.getValue()).intValue() != 0) ? 0 : 1;
    }

    public final void setActionMoveJob(CompletableJob completableJob) {
        k.m(completableJob, "<set-?>");
        this.B = completableJob;
    }

    public final void setApplyGestureJob(CompletableJob completableJob) {
        k.m(completableJob, "<set-?>");
        this.C = completableJob;
    }

    public final void setDirection(int i6) {
        this.f7211z = i6;
    }

    public final void setLastTargetFloat(float f10) {
        this.f7195i = f10;
    }

    public final void setOffsetX(int i6) {
        this.f7196j = i6;
    }

    public final void setOffsetY(int i6) {
        this.f7197k = i6;
    }

    public final void setOrderCache(boolean z2) {
        this.f7199m = z2;
    }

    public final void setRegionSamplingHelper(RegionSamplingHelper regionSamplingHelper) {
        this.f7210y = regionSamplingHelper;
    }

    public final void setResetVIJob(CompletableJob completableJob) {
        k.m(completableJob, "<set-?>");
        this.A = completableJob;
    }

    public final void setScale(float f10) {
        this.f7198l = f10;
    }

    public final void setTintAnimator(ValueAnimator valueAnimator) {
        k.m(valueAnimator, "<set-?>");
        this.f7194h = valueAnimator;
    }
}
