package zb;

import android.content.Context;
import android.graphics.PointF;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.JankWrapper;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.ui.common.pagereorder.PageReorder;
import com.honeyspace.ui.common.touch.TouchController;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class n implements TouchController, ScaleGestureDetector.OnScaleGestureListener, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneyScreenManager f26319e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyScreen f26320h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final AccessibilityUtils f26321i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneySharedData f26322j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final PageReorder f26323k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final um.a f26324l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f26325m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ScaleGestureDetector f26326n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f26327o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f26328p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public HomeScreen f26329q;

    public n(Context context, HoneyScreenManager honeyScreenManager, HoneyScreen honeyScreen, AccessibilityUtils accessibilityUtils, HoneySharedData honeySharedData, PageReorder pageReorder, r9.b bVar) {
        gi.k.m(honeyScreenManager, "honeyScreenManager");
        gi.k.m(accessibilityUtils, "accessibilityUtils");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(pageReorder, "pageReorder");
        this.f26319e = honeyScreenManager;
        this.f26320h = honeyScreen;
        this.f26321i = accessibilityUtils;
        this.f26322j = honeySharedData;
        this.f26323k = pageReorder;
        this.f26324l = bVar;
        this.f26325m = "PageEditTouchController";
        this.f26329q = HomeScreen.Edit.INSTANCE;
        ScaleGestureDetector scaleGestureDetector = new ScaleGestureDetector(context, this);
        this.f26326n = scaleGestureDetector;
        scaleGestureDetector.setQuickScaleEnabled(false);
        scaleGestureDetector.setStylusScaleEnabled(false);
    }

    public final boolean a() {
        HoneyScreen honeyScreen = this.f26320h;
        return (gi.k.d(honeyScreen.getCurrentChangeState(), honeyScreen.getCurrentHoneyState()) ^ true) || this.f26319e.isOnStateTransition();
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final void clearTouchOperation() {
        TouchController.DefaultImpls.clearTouchOperation(this);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f26325m;
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean isScrollableItemTouch(PointF pointF) {
        return TouchController.DefaultImpls.isScrollableItemTouch(this, pointF);
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean isTouchOperation() {
        return TouchController.DefaultImpls.isTouchOperation(this);
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean onControllerInterceptTouchEvent(MotionEvent motionEvent) {
        QuickOptionUtil.Companion companion = QuickOptionUtil.Companion;
        if (!companion.isShowQuickOption() && !companion.isDragging() && !a()) {
            MutableStateFlow state = HoneySharedDataKt.getState(this.f26322j, "HomeDataLoading");
            if (!(state != null ? ((Boolean) state.getValue()).booleanValue() : false)) {
                PageReorder pageReorder = this.f26323k;
                if (!(pageReorder.isActiveTouchEvent() && pageReorder.isStartedSpringAnimation())) {
                    ScaleGestureDetector scaleGestureDetector = this.f26326n;
                    LogTagBuildersKt.info(this, "onControllerInterceptTouchEvent, isInProgress = " + scaleGestureDetector.isInProgress());
                    if (motionEvent != null) {
                        scaleGestureDetector.onTouchEvent(motionEvent);
                    }
                    return scaleGestureDetector.isInProgress();
                }
            }
        }
        return false;
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean onControllerTouchEvent(MotionEvent motionEvent) {
        QuickOptionUtil.Companion companion = QuickOptionUtil.Companion;
        if (companion.isShowQuickOption() || companion.isDragging() || this.f26321i.isMoveMode() || a()) {
            return false;
        }
        MutableStateFlow state = HoneySharedDataKt.getState(this.f26322j, "HomeDataLoading");
        if (state != null ? ((Boolean) state.getValue()).booleanValue() : false) {
            return false;
        }
        ScaleGestureDetector scaleGestureDetector = this.f26326n;
        LogTagBuildersKt.info(this, "onControllerTouchEvent, isInProgress = " + scaleGestureDetector.isInProgress());
        if (motionEvent != null) {
            return scaleGestureDetector.onTouchEvent(motionEvent);
        }
        return false;
    }

    @Override // android.view.ScaleGestureDetector.OnScaleGestureListener
    public final boolean onScale(ScaleGestureDetector scaleGestureDetector) {
        gi.k.m(scaleGestureDetector, "detector");
        LogTagBuildersKt.info(this, "onScale to " + this.f26329q);
        float scaleFactor = scaleGestureDetector.getScaleFactor() * this.f26327o;
        this.f26327o = scaleFactor;
        boolean zD = false;
        if ((scaleFactor > 1.0f && gi.k.d(this.f26329q, HomeScreen.Edit.INSTANCE)) || (this.f26327o < 1.0f && gi.k.d(this.f26329q, HomeScreen.Normal.INSTANCE))) {
            this.f26327o = 1.0f;
            return false;
        }
        HomeScreen homeScreen = this.f26329q;
        Object obj = HomeScreen.Edit.INSTANCE;
        float f10 = gi.k.d(homeScreen, obj) ? this.f26327o : 1 / this.f26327o;
        float f11 = 1;
        float scaleFactor2 = (f11 - scaleGestureDetector.getScaleFactor()) / scaleGestureDetector.getTimeDelta();
        if (Math.abs(scaleFactor2) >= 0.001f) {
            if (scaleFactor2 <= 0.0f) {
                obj = HomeScreen.Normal.INSTANCE;
            }
            zD = gi.k.d(obj, this.f26329q);
        } else if (f10 <= 0.65f) {
            zD = true;
        }
        this.f26328p = zD;
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f26319e, this.f26329q, f11 - f10, false, false, false, false, false, 0L, 0.0f, 380, null);
        return true;
    }

    @Override // android.view.ScaleGestureDetector.OnScaleGestureListener
    public final boolean onScaleBegin(ScaleGestureDetector scaleGestureDetector) {
        gi.k.m(scaleGestureDetector, "detector");
        LogTagBuildersKt.info(this, "onScaleBegin");
        HoneyScreen honeyScreen = this.f26320h;
        HoneyState currentHoneyState = honeyScreen.getCurrentHoneyState();
        HomeScreen homeScreen = HomeScreen.Normal.INSTANCE;
        if (!gi.k.d(currentHoneyState, homeScreen) && !gi.k.d(honeyScreen.getCurrentHoneyState(), HomeScreen.Edit.INSTANCE)) {
            return false;
        }
        this.f26327o = 1.0f;
        this.f26328p = false;
        HoneyState currentHoneyState2 = honeyScreen.getCurrentHoneyState();
        HomeScreen.Edit edit = HomeScreen.Edit.INSTANCE;
        if (!gi.k.d(currentHoneyState2, edit)) {
            homeScreen = edit;
        }
        this.f26329q = homeScreen;
        if (!gi.k.d(homeScreen, edit)) {
            return true;
        }
        JankWrapper.INSTANCE.cancel(JankWrapper.CUJ.OPEN_ALL_APPS);
        return true;
    }

    @Override // android.view.ScaleGestureDetector.OnScaleGestureListener
    public final void onScaleEnd(ScaleGestureDetector scaleGestureDetector) {
        gi.k.m(scaleGestureDetector, "detector");
        LogTagBuildersKt.info(this, "onScaleEnd");
        this.f26327o = scaleGestureDetector.getScaleFactor() * this.f26327o;
        HomeScreen homeScreen = this.f26329q;
        HomeScreen.Edit edit = HomeScreen.Edit.INSTANCE;
        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f26319e, this.f26329q, 1 - Math.min(1.0f, Math.max(0.0f, gi.k.d(homeScreen, edit) ? this.f26327o : 1 / this.f26327o)), false, false, !this.f26328p, false, false, 0L, 0.0f, 492, null);
        if (gi.k.d(this.f26329q, edit) && this.f26328p) {
            this.f26324l.mo181invoke();
        }
    }
}
