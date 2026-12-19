package com.honeyspace.ui.honeypots.stackedwidget.presentation;

import an.b;
import an.c;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.SemBlurInfo;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import androidx.recyclerview.widget.t2;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.transition.utils.GraphicsUtils;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetFastRecyclerView;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import fd.a;
import fd.a0;
import fd.b0;
import fd.c0;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import nm.t;

/* JADX INFO: loaded from: classes2.dex */
public final class StackedWidgetFastRecyclerView extends FastRecyclerView {

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final /* synthetic */ int f7104u = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7105e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public StackedWidgetViewModel f7106h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f7107i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final float f7108j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Job f7109k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f7110l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f7111m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public float f7112n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final float f7113o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f7114p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f7115q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final Rect f7116r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final ValueAnimator f7117s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final ValueAnimator f7118t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public StackedWidgetFastRecyclerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7105e = "StackedWidgetFastRecyclerView";
        final int i6 = 1;
        this.f7107i = true;
        this.f7108j = 1.0f;
        this.f7110l = getResources().getDimensionPixelSize(R.dimen.stacked_widget_bg_radius);
        this.f7111m = getResources().getColor(R.color.stacked_widget_scroll_bg_color, null);
        TypedValue typedValue = new TypedValue();
        getResources().getValue(R.integer.stacked_widget_scroll_bg_alpha, typedValue, true);
        this.f7112n = typedValue.getFloat();
        TypedValue typedValue2 = new TypedValue();
        getResources().getValue(R.integer.stacked_widget_indicator_alpha, typedValue2, true);
        this.f7113o = typedValue2.getFloat();
        final int i10 = 0;
        this.f7116r = new Rect(0, 0, 0, 0);
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(new float[0]);
        valueAnimatorOfFloat.setInterpolator(new DecelerateInterpolator());
        valueAnimatorOfFloat.setDuration(300L);
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener(this) { // from class: fd.z

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ StackedWidgetFastRecyclerView f11177h;

            {
                this.f11177h = this;
            }

            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                int i11 = i10;
                StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView = this.f11177h;
                switch (i11) {
                    case 0:
                        StackedWidgetFastRecyclerView.c(stackedWidgetFastRecyclerView, valueAnimator);
                        break;
                    default:
                        int i12 = StackedWidgetFastRecyclerView.f7104u;
                        stackedWidgetFastRecyclerView.getClass();
                        Object animatedValue = valueAnimator.getAnimatedValue();
                        gi.k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                        stackedWidgetFastRecyclerView.getFrViewModel().updateIndicatorAlpha(stackedWidgetFastRecyclerView.f7113o * ((Float) animatedValue).floatValue());
                        break;
                }
            }
        });
        valueAnimatorOfFloat.addListener(new b0(valueAnimatorOfFloat, this, i6));
        valueAnimatorOfFloat.addListener(new a0(this, i10));
        valueAnimatorOfFloat.addListener(new b0(valueAnimatorOfFloat, this, i10));
        this.f7117s = valueAnimatorOfFloat;
        ValueAnimator valueAnimatorOfFloat2 = ValueAnimator.ofFloat(new float[0]);
        valueAnimatorOfFloat2.setInterpolator(new DecelerateInterpolator());
        valueAnimatorOfFloat2.setDuration(400L);
        valueAnimatorOfFloat2.addUpdateListener(new ValueAnimator.AnimatorUpdateListener(this) { // from class: fd.z

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ StackedWidgetFastRecyclerView f11177h;

            {
                this.f11177h = this;
            }

            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                int i11 = i6;
                StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView = this.f11177h;
                switch (i11) {
                    case 0:
                        StackedWidgetFastRecyclerView.c(stackedWidgetFastRecyclerView, valueAnimator);
                        break;
                    default:
                        int i12 = StackedWidgetFastRecyclerView.f7104u;
                        stackedWidgetFastRecyclerView.getClass();
                        Object animatedValue = valueAnimator.getAnimatedValue();
                        gi.k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
                        stackedWidgetFastRecyclerView.getFrViewModel().updateIndicatorAlpha(stackedWidgetFastRecyclerView.f7113o * ((Float) animatedValue).floatValue());
                        break;
                }
            }
        });
        valueAnimatorOfFloat2.addListener(new a0(this, i6));
        valueAnimatorOfFloat2.addListener(new b0(valueAnimatorOfFloat2, this, 2));
        this.f7118t = valueAnimatorOfFloat2;
    }

    public static void c(StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView, ValueAnimator valueAnimator) {
        stackedWidgetFastRecyclerView.getClass();
        Object animatedValue = valueAnimator.getAnimatedValue();
        k.k(animatedValue, "null cannot be cast to non-null type kotlin.Float");
        float fFloatValue = ((Float) animatedValue).floatValue();
        int colorAlphaBound = GraphicsUtils.INSTANCE.getColorAlphaBound(stackedWidgetFastRecyclerView.f7111m, (int) (stackedWidgetFastRecyclerView.f7112n * fFloatValue * ScoverState.TYPE_NFC_SMART_COVER));
        if (Rune.Companion.getSUPPORT_REALTIME_BLUR()) {
            SemBlurInfo.Builder radius = new SemBlurInfo.Builder(0).setBackgroundCornerRadius(stackedWidgetFastRecyclerView.f7110l).setBackgroundColor(colorAlphaBound).setRadius((int) (100 * fFloatValue));
            k.l(radius, "Builder(SemBlurInfo.BLUR…adius(blurAmount.toInt())");
            stackedWidgetFastRecyclerView.semSetBlurInfo(radius.build());
        } else {
            Drawable background = stackedWidgetFastRecyclerView.getBackground();
            GradientDrawable gradientDrawable = background instanceof GradientDrawable ? (GradientDrawable) background : null;
            if (gradientDrawable != null) {
                gradientDrawable.setColor(colorAlphaBound);
            }
        }
    }

    private final float getScrollProgress() {
        int measuredWidth = getMeasuredWidth();
        float fAbs = Math.abs((getScrollX() - ((isRtl() ? (getChildCount() - 1) - getCurrentPage() : getCurrentPage()) * measuredWidth)) / measuredWidth) % 1.0f;
        if (fAbs == 0.0f) {
            return fAbs;
        }
        return !(Math.signum(fAbs) == Math.signum(1.0f)) ? fAbs + 1.0f : fAbs;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final t2 createViewHolder(int i6, boolean z2) {
        LogTagBuildersKt.info(this, "createViewHolder " + i6 + " " + getChildCount());
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = getAdapter();
        t2 t2VarCreateViewHolder = adapter != null ? adapter.createViewHolder(this, 0) : null;
        k.k(t2VarCreateViewHolder, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetAdapter.ViewBindingHolder");
        a aVar = (a) t2VarCreateViewHolder;
        addView(aVar.f11023e.getRoot());
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter2 = getAdapter();
        if (adapter2 != null) {
            adapter2.addPage(aVar, i6);
        }
        return aVar;
    }

    public final void d() {
        Job job = this.f7109k;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        ValueAnimator valueAnimator = this.f7118t;
        Object animatedValue = valueAnimator.getAnimatedValue();
        if (animatedValue == null) {
            animatedValue = Float.valueOf(0.0f);
        }
        if (((Float) animatedValue).floatValue() == 0.0f) {
            return;
        }
        Object animatedValue2 = valueAnimator.getAnimatedValue();
        if (animatedValue2 == null) {
            animatedValue2 = Float.valueOf(1.0f);
        }
        valueAnimator.setFloatValues(((Float) animatedValue2).floatValue(), 0.0f);
        valueAnimator.start();
    }

    public final void e() {
        Job job = this.f7109k;
        boolean z2 = false;
        if (job != null && job.isActive()) {
            z2 = true;
        }
        if (z2) {
            return;
        }
        this.f7109k = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new c0(this, null), 3, null);
    }

    public final void f() {
        Job job = this.f7109k;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        ValueAnimator valueAnimator = this.f7118t;
        Object animatedValue = valueAnimator.getAnimatedValue();
        if (animatedValue == null) {
            animatedValue = Float.valueOf(0.0f);
        }
        valueAnimator.setFloatValues(((Float) animatedValue).floatValue(), 1.0f);
        valueAnimator.start();
    }

    public final void g() {
        if (Rune.Companion.getSUPPORT_REALTIME_BLUR()) {
            semSetBlurInfo(null);
        } else {
            setBackground(null);
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public float getChildScaleX() {
        return this.f7108j;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public boolean getSupportCoverSyncPage() {
        return false;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public boolean getSupportLoopPage() {
        return this.f7107i;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView, android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7105e;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final t2 getViewHolder(int i6) {
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = getAdapter();
        if ((adapter != null ? adapter.getViewHolder(i6) : null) == null) {
            return null;
        }
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter2 = getAdapter();
        t2 viewHolder = adapter2 != null ? adapter2.getViewHolder(i6) : null;
        k.k(viewHolder, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetAdapter.ViewBindingHolder");
        return (a) viewHolder;
    }

    public final StackedWidgetViewModel getViewModel() {
        StackedWidgetViewModel stackedWidgetViewModel = this.f7106h;
        if (stackedWidgetViewModel != null) {
            return stackedWidgetViewModel;
        }
        k.Z("viewModel");
        throw null;
    }

    public final void h() {
        c cVarX0 = k9.c.X0(0, getChildCount());
        ArrayList<View> arrayList = new ArrayList();
        Iterator it = cVarX0.iterator();
        while (it.hasNext()) {
            View childAt = getChildAt(((t) it).a());
            if (childAt != null) {
                arrayList.add(childAt);
            }
        }
        for (View view : arrayList) {
            view.setScaleX(1.0f);
            view.setScaleY(1.0f);
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void onEndPageScrolling() {
        super.onEndPageScrolling();
        if (!isPageScrolling() && !isScrollingForLooping()) {
            d();
            ValueAnimator valueAnimator = this.f7117s;
            Object animatedValue = valueAnimator.getAnimatedValue();
            if (animatedValue == null) {
                animatedValue = Float.valueOf(0.0f);
            }
            if (!(((Float) animatedValue).floatValue() == 0.0f)) {
                Object animatedValue2 = valueAnimator.getAnimatedValue();
                if (animatedValue2 == null) {
                    animatedValue2 = Float.valueOf(1.0f);
                }
                valueAnimator.setFloatValues(((Float) animatedValue2).floatValue(), 0.0f);
                valueAnimator.start();
            }
            h();
            int currentPage = getCurrentPage();
            getViewModel().updateCurrentPage(currentPage);
            LogTagBuildersKt.info(this, "saveCurrentPageIndex - currentPage: " + currentPage);
        }
        SALogging saLogging = getSaLogging();
        Context context = getContext();
        k.l(context, "context");
        SALogging.insertEventLog$default(saLogging, context, SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.STACKED_WIDGET_SWIPE, 0L, null, null, 56, null);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView, android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (motionEvent != null) {
            int action = motionEvent.getAction();
            if (action == 0) {
                this.f7114p = true;
                int[] iArr = new int[2];
                getLocationOnScreen(iArr);
                int i6 = iArr[0];
                this.f7116r.set(i6, iArr[1], getWidth() + i6, getHeight() + iArr[1]);
            } else if (action == 1 || action == 3) {
                this.f7115q = false;
            }
        }
        boolean zOnInterceptTouchEvent = super.onInterceptTouchEvent(motionEvent);
        if (isScrollingForLooping()) {
            return true;
        }
        return zOnInterceptTouchEvent;
    }

    @Override // android.view.View
    public final void onScrollChanged(int i6, int i10, int i11, int i12) {
        super.onScrollChanged(i6, i10, i11, i12);
        if (isScrollingForLooping() || isPageScrolling()) {
            float scrollProgress = getScrollProgress();
            if (scrollProgress == 0.0f) {
                h();
                return;
            }
            float interpolation = gd.a.f12116c.getInterpolation(Math.min(scrollProgress, 1.0f - scrollProgress));
            ExtensionFloat extensionFloat = ExtensionFloat.INSTANCE;
            float fComp = (extensionFloat.comp(interpolation) * extensionFloat.comp(0.86f)) + 0.86f;
            c cVarX0 = k9.c.X0(0, getChildCount());
            ArrayList<View> arrayList = new ArrayList();
            Iterator it = cVarX0.iterator();
            while (((b) it).hasNext()) {
                View childAt = getChildAt(((t) it).a());
                if (childAt != null) {
                    arrayList.add(childAt);
                }
            }
            for (View view : arrayList) {
                view.setScaleX(fComp);
                view.setScaleY(fComp);
            }
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void onStartPageScrolling() {
        super.onStartPageScrolling();
        f();
        ValueAnimator valueAnimator = this.f7117s;
        Object animatedValue = valueAnimator.getAnimatedValue();
        if (animatedValue == null) {
            animatedValue = Float.valueOf(0.0f);
        }
        valueAnimator.setFloatValues(((Float) animatedValue).floatValue(), 1.0f);
        valueAnimator.start();
    }

    /* JADX WARN: Code restructure failed: missing block: B:13:0x0024, code lost:
    
        if (r5.f7116r.contains((int) r6.getRawX(), (int) r6.getRawY()) == false) goto L14;
     */
    @Override // com.honeyspace.ui.common.FastRecyclerView, android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent != null) {
            int action = motionEvent.getAction();
            if (action == 0) {
                this.f7114p = true;
            } else if (action != 1) {
                if (action == 2) {
                    if (!this.f7115q) {
                    }
                    if (this.f7114p) {
                        this.f7114p = false;
                        this.f7115q = true;
                        motionEvent.setAction(1);
                        super.onTouchEvent(motionEvent);
                    }
                    return true;
                }
            } else if (this.f7115q) {
                this.f7115q = false;
                return true;
            }
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public void setSupportLoopPage(boolean z2) {
        this.f7107i = z2;
    }

    public final void setViewModel(StackedWidgetViewModel stackedWidgetViewModel) {
        k.m(stackedWidgetViewModel, "<set-?>");
        this.f7106h = stackedWidgetViewModel;
    }
}
