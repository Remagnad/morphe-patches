package com.honeyspace.ui.honeypots.homescreen.presentation;

import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.Intent;
import android.graphics.PointF;
import android.hardware.display.DisplayManager;
import android.hardware.display.SemWifiDisplayStatus;
import android.util.AttributeSet;
import android.view.DragEvent;
import android.view.GestureDetector;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.ClassicDexModeHelper;
import com.honeyspace.common.utils.NavigationSizeSource;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneyWindowController;
import com.honeyspace.sdk.NavigationModeSource;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.ui.common.LocatedAppBouncing;
import com.honeyspace.ui.common.SPayHandler;
import com.honeyspace.ui.common.ScreenView;
import com.honeyspace.ui.common.drag.DragAnimationOperator;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragShadowBuilderWrapper;
import com.honeyspace.ui.common.drag.DragVIProvider;
import com.honeyspace.ui.common.drag.OutlineBitmapProvider;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.pagereorder.PageReorder;
import com.honeyspace.ui.common.touch.TouchController;
import com.honeyspace.ui.common.trace.TraceUtils;
import com.honeyspace.ui.common.util.MotionEventUtils;
import com.honeyspace.ui.common.widget.ResizableFrameHolder;
import com.honeyspace.ui.common.widget.SpannableView;
import com.honeyspace.ui.common.wrapper.PowerManagerWrapper;
import com.honeyspace.ui.honeypots.homescreen.presentation.HomeView;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import nm.m;
import nm.o;
import um.c;
import vb.d;
import vb.h;
import xb.a;
import xb.f;
import zb.l;

/* JADX INFO: loaded from: classes2.dex */
public final class HomeView extends FrameLayout implements DragAnimationOperator, ScreenView, LogTag {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final /* synthetic */ int f6903s = 0;

    @Inject
    public AccessibilityUtils accessibilityUtils;

    @Inject
    public a contextPopupMenu;

    @Inject
    public ClassicDexModeHelper deXModeHelper;

    @Inject
    public CoroutineDispatcher defaultDispatcher;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6904e;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f6905h;

    @Inject
    public CoroutineScope honeyPotScope;

    @Inject
    public HoneyScreenManager honeyScreenManager;

    @Inject
    public HoneySharedData honeySharedData;

    @Inject
    public HoneyWindowController honeyWindowController;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public TouchController f6906i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public HoneyScreen f6907j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public GestureDetector f6908k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public PowerManagerWrapper f6909l;

    @Inject
    public LocatedAppBouncing locatedAppBouncing;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public c f6910m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public AnimatorSet f6911n;

    @Inject
    public NavigationModeSource navigationModeSource;

    @Inject
    public NavigationSizeSource navigationSizeSource;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final PointF f6912o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ArrayList f6913p;

    @Inject
    public h pageOverlayMover;

    @Inject
    public PageReorder pageReorder;

    @Inject
    public PreferenceDataSource preferenceDataSource;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f6914q;

    @Inject
    public QuickOptionUtil quickOptionUtil;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public c f6915r;

    @Inject
    public ResizableFrameHolder resizableFrameHolder;

    @Inject
    public SPayHandler sPayHandler;

    @Inject
    public SALogging saLogging;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HomeView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6904e = "HomeView";
        this.f6905h = new ArrayList();
        this.f6912o = new PointF();
        this.f6913p = new ArrayList();
        this.f6914q = true;
    }

    public static void a(HomeView homeView, View view, PointF pointF, boolean z2, HomeView homeView2, float f10, float f11, PointF pointF2, PointF pointF3, ValueAnimator valueAnimator) {
        k.m(homeView, "this$0");
        k.m(view, "$dragView");
        k.m(pointF, "$startTargetPoint");
        k.m(homeView2, "$parent");
        k.m(pointF3, "$targetCenterPointF");
        k.m(valueAnimator, "it");
        PointF dragLocationPointF = homeView.getDragLocationPointF();
        if (view instanceof SpannableView) {
            float animatedFraction = valueAnimator.getAnimatedFraction() * (dragLocationPointF.x - pointF.x);
            view.setTranslationX(z2 ? -(homeView2.getWidth() - ((f10 + animatedFraction) + view.getWidth())) : f10 + animatedFraction);
            view.setTranslationY((valueAnimator.getAnimatedFraction() * (dragLocationPointF.y - pointF.y)) + f11);
        } else {
            if (pointF2 != null) {
                dragLocationPointF.x += pointF2.x;
                dragLocationPointF.y += pointF2.y;
            }
            float animatedFraction2 = valueAnimator.getAnimatedFraction() * ((dragLocationPointF.x - pointF3.x) - f10);
            view.setTranslationX(z2 ? -(homeView2.getWidth() - ((f10 + animatedFraction2) + view.getWidth())) : f10 + animatedFraction2);
            view.setTranslationY((valueAnimator.getAnimatedFraction() * ((dragLocationPointF.y - pointF3.y) - f11)) + f11);
        }
    }

    public static void b(View view, DragVIProvider dragVIProvider, HomeView homeView, PointF pointF, boolean z2, HomeView homeView2, PointF pointF2, ValueAnimator valueAnimator) {
        k.m(view, "$dragView");
        k.m(dragVIProvider, "$dragScale");
        k.m(homeView, "this$0");
        k.m(pointF, "$targetCenterPointF");
        k.m(homeView2, "$parent");
        k.m(valueAnimator, "it");
        view.setScaleX(dragVIProvider.getFromValueF() - (valueAnimator.getAnimatedFraction() * (dragVIProvider.getFromValueF() - dragVIProvider.getToValueF())));
        view.setScaleY(view.getScaleX());
        PointF dragLocationPointF = homeView.getDragLocationPointF();
        if (pointF2 != null) {
            dragLocationPointF.x += pointF2.x;
            dragLocationPointF.y += pointF2.y;
        }
        float f10 = dragLocationPointF.x - pointF.x;
        if (z2) {
            f10 = -(homeView2.getWidth() - (view.getWidth() + f10));
        }
        view.setTranslationX(f10);
        view.setTranslationY(dragLocationPointF.y - pointF.y);
    }

    private final PointF getDragLocationPointF() {
        return new PointF(getDownTouchRawPos().x, getDownTouchRawPos().y);
    }

    public final void d(boolean z2) {
        ArrayList arrayList = this.f6905h;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (obj instanceof l) {
                arrayList2.add(obj);
            }
        }
        if (!arrayList2.isEmpty()) {
            ArrayList arrayList3 = new ArrayList();
            for (Object obj2 : arrayList) {
                if (obj2 instanceof l) {
                    arrayList3.add(obj2);
                }
            }
            l lVar = (l) arrayList3.get(0);
            if (lVar.a().getMediaPage().getValue().booleanValue() && lVar.b()) {
                d dVar = lVar.f26314u;
                if (dVar == null) {
                    k.Z("minusOnePageMover");
                    throw null;
                }
                dVar.e(true);
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchDragEvent(DragEvent dragEvent) {
        if (dragEvent != null) {
            getDownTouchRawPos().set(dragEvent.getX(), dragEvent.getY());
        }
        return super.dispatchDragEvent(dragEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        k.m(keyEvent, "event");
        if (this.quickOptionUtil == null || !getQuickOptionUtil().handleKeyEvent(keyEvent)) {
            return super.dispatchKeyEvent(keyEvent);
        }
        ResizableFrameHolder.clearResizeFrameIfExists$default(getResizableFrameHolder(), null, 1, null);
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:32:0x0068  */
    /* JADX WARN: Code duplicated, block: B:34:0x006e  */
    /* JADX WARN: Code duplicated, block: B:36:0x0072  */
    /* JADX WARN: Code duplicated, block: B:39:0x008c  */
    /* JADX WARN: Code duplicated, block: B:42:0x0094  */
    /* JADX WARN: Code duplicated, block: B:65:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:74:0x00f8  */
    /* JADX WARN: Code duplicated, block: B:77:0x00fd  */
    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        boolean z2;
        boolean z3;
        boolean z9;
        boolean z10;
        Integer num;
        HoneyScreen honeyScreen;
        c cVar;
        if (motionEvent != null && MotionEventUtils.INSTANCE.isSPenButtonPressed(motionEvent)) {
            LogTagBuildersKt.info(this, "dispatchTouchEvent return SPen button pressed");
            return false;
        }
        if (!isDragAnimRunning() && motionEvent != null) {
            getDownTouchRawPos().set(motionEvent.getX(), motionEvent.getY());
        }
        if (motionEvent == null) {
            z2 = false;
        } else {
            if ((motionEvent.getSource() & 12290) != 4098 || motionEvent.getToolType(0) != 1 || (honeyScreen = this.f6907j) == null) {
                z3 = false;
            } else if (k.d(honeyScreen.getCurrentHoneyState(), HomeScreen.Normal.INSTANCE)) {
                if (motionEvent.getAction() == 0) {
                    cVar = this.f6910m;
                    if (cVar != null) {
                        k.Z("isTapVacantCell");
                        throw null;
                    }
                    if (((Boolean) cVar.invoke(new PointF(motionEvent.getRawX(), motionEvent.getRawY()))).booleanValue()) {
                        z3 = false;
                    }
                }
                z3 = true;
            } else {
                HoneyScreen honeyScreen2 = this.f6907j;
                if (honeyScreen2 == null) {
                    k.Z("honeyScreen");
                    throw null;
                }
                if (k.d(honeyScreen2.getCurrentHoneyState(), HomeScreen.Transition.INSTANCE)) {
                    if (motionEvent.getAction() == 0) {
                        cVar = this.f6910m;
                        if (cVar != null) {
                            k.Z("isTapVacantCell");
                            throw null;
                        }
                        if (((Boolean) cVar.invoke(new PointF(motionEvent.getRawX(), motionEvent.getRawY()))).booleanValue()) {
                            z3 = false;
                        }
                    }
                    z3 = true;
                } else {
                    z3 = false;
                }
            }
            if (z3) {
                if (this.globalSettingsDataSource == null || ((num = (Integer) getGlobalSettingsDataSource().get(GlobalSettingKeys.INSTANCE.getDOUBLE_TAP_TO_SLEEP()).getValue()) != null && num.intValue() == 0)) {
                    z10 = false;
                } else {
                    HoneyScreen honeyScreen3 = this.f6907j;
                    if (honeyScreen3 == null) {
                        k.Z("honeyScreen");
                        throw null;
                    }
                    if (!k.d(honeyScreen3.getCurrentHoneyState(), HomeScreen.Normal.INSTANCE)) {
                        HoneyScreen honeyScreen4 = this.f6907j;
                        if (honeyScreen4 == null) {
                            k.Z("honeyScreen");
                            throw null;
                        }
                        if (!k.d(honeyScreen4.getCurrentHoneyState(), HomeScreen.Transition.INSTANCE)) {
                            z10 = false;
                        }
                    }
                    z10 = true;
                }
                if (z10) {
                    GestureDetector gestureDetector = this.f6908k;
                    if (gestureDetector == null) {
                        k.Z("gestureDetector");
                        throw null;
                    }
                    if (gestureDetector.onTouchEvent(motionEvent)) {
                        z9 = true;
                    } else {
                        z9 = false;
                    }
                } else {
                    z9 = false;
                }
            } else {
                z9 = false;
            }
            if (z9) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        if (z2) {
            LogTagBuildersKt.info(this, "dispatchTouchEvent return by double tap");
            return true;
        }
        if ((motionEvent != null && motionEvent.getAction() == 0) && this.locatedAppBouncing != null) {
            getLocatedAppBouncing().resetLocatedApp();
        }
        if (this.quickOptionUtil != null && QuickOptionUtil.DefaultImpls.handleTouchEvent$default(getQuickOptionUtil(), motionEvent, false, 2, null)) {
            if (getResizableFrameHolder().isWidgetResizeShowing()) {
                if (!(motionEvent != null && motionEvent.getAction() == 1)) {
                    return super.dispatchTouchEvent(motionEvent);
                }
            }
            LogTagBuildersKt.info(this, "dispatchTouchEvent return by quick option touch");
            return false;
        }
        HoneyScreen honeyScreen5 = this.f6907j;
        if (honeyScreen5 != null) {
            if (honeyScreen5 == null) {
                k.Z("honeyScreen");
                throw null;
            }
            if (k.d(honeyScreen5.getCurrentHoneyState(), HomeScreen.Normal.INSTANCE)) {
                if (motionEvent != null && motionEvent.getAction() == 0) {
                    a contextPopupMenu = getContextPopupMenu();
                    contextPopupMenu.getClass();
                    k.m(motionEvent, "event");
                    contextPopupMenu.f25292j = motionEvent;
                }
            }
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public final ValueAnimator e(View view, PointF pointF, DragVIProvider dragVIProvider, PointF pointF2) {
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        valueAnimatorOfFloat.setDuration(dragVIProvider.getDuration());
        valueAnimatorOfFloat.setInterpolator(dragVIProvider.getInterpolator());
        valueAnimatorOfFloat.addUpdateListener(new ra.d(view, dragVIProvider, this, pointF, getLayoutDirection() == 1, this, pointF2, 1));
        return valueAnimatorOfFloat;
    }

    public final void f() {
        ArrayList arrayList = this.f6905h;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (obj instanceof l) {
                arrayList2.add(obj);
            }
        }
        if (!arrayList2.isEmpty()) {
            ArrayList arrayList3 = new ArrayList();
            for (Object obj2 : arrayList) {
                if (obj2 instanceof l) {
                    arrayList3.add(obj2);
                }
            }
            d dVar = ((l) arrayList3.get(0)).f26314u;
            if (dVar == null) {
                k.Z("minusOnePageMover");
                throw null;
            }
            dVar.onDestroy();
        }
    }

    @Override // com.honeyspace.ui.common.drag.DragAnimationOperator
    public final void finish() {
        AnimatorSet animatorSet = this.f6911n;
        if (animatorSet == null || !animatorSet.isRunning()) {
            return;
        }
        animatorSet.cancel();
    }

    /* JADX WARN: Code duplicated, block: B:12:0x002d  */
    /* JADX WARN: Code duplicated, block: B:22:0x0042  */
    public final void g() {
        boolean z2;
        boolean z3;
        Object systemService = getContext().getSystemService("display");
        k.k(systemService, "null cannot be cast to non-null type android.hardware.display.DisplayManager");
        DisplayManager displayManager = (DisplayManager) systemService;
        if (displayManager.semCheckScreenSharingSupported() == 0) {
            SemWifiDisplayStatus semWifiDisplayStatusSemGetWifiDisplayStatus = displayManager.semGetWifiDisplayStatus();
            if (semWifiDisplayStatusSemGetWifiDisplayStatus == null) {
                z2 = false;
            } else {
                if (semWifiDisplayStatusSemGetWifiDisplayStatus.getActiveDisplayState() == 2) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            }
            if (z2) {
                SemWifiDisplayStatus semWifiDisplayStatusSemGetWifiDisplayStatus2 = displayManager.semGetWifiDisplayStatus();
                if (semWifiDisplayStatusSemGetWifiDisplayStatus2 != null) {
                    z3 = semWifiDisplayStatusSemGetWifiDisplayStatus2.getConnectedState() == 0;
                }
                if (z3 && !(getDeXModeHelper().getCurrentMode() instanceof ClassicDexModeHelper.Mode.DUAL)) {
                    LogTagBuildersKt.info(this, "show black screen with double tap");
                    getContext().sendBroadcast(new Intent("com.samsung.android.smartmirroring.controller.SHOW_BLACK_SCREEN"));
                    return;
                }
            }
        }
        LogTagBuildersKt.info(this, "go to sleep with double tap");
        PowerManagerWrapper powerManagerWrapper = this.f6909l;
        if (powerManagerWrapper == null) {
            k.Z("powerManagerWrapper");
            throw null;
        }
        powerManagerWrapper.goToSleep();
        SALogging saLogging = getSaLogging();
        Context context = getContext();
        k.l(context, "context");
        SALogging.insertEventLog$default(saLogging, context, SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.DOUBLE_TAP_TO_SLEEP, 0L, null, null, 56, null);
    }

    public final AccessibilityUtils getAccessibilityUtils() {
        AccessibilityUtils accessibilityUtils = this.accessibilityUtils;
        if (accessibilityUtils != null) {
            return accessibilityUtils;
        }
        k.Z("accessibilityUtils");
        throw null;
    }

    public final a getContextPopupMenu() {
        a aVar = this.contextPopupMenu;
        if (aVar != null) {
            return aVar;
        }
        k.Z("contextPopupMenu");
        throw null;
    }

    public final ClassicDexModeHelper getDeXModeHelper() {
        ClassicDexModeHelper classicDexModeHelper = this.deXModeHelper;
        if (classicDexModeHelper != null) {
            return classicDexModeHelper;
        }
        k.Z("deXModeHelper");
        throw null;
    }

    public final CoroutineDispatcher getDefaultDispatcher() {
        CoroutineDispatcher coroutineDispatcher = this.defaultDispatcher;
        if (coroutineDispatcher != null) {
            return coroutineDispatcher;
        }
        k.Z("defaultDispatcher");
        throw null;
    }

    @Override // com.honeyspace.ui.common.drag.DragAnimationOperator
    public PointF getDownTouchRawPos() {
        return this.f6912o;
    }

    public final GlobalSettingsDataSource getGlobalSettingsDataSource() {
        GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
        if (globalSettingsDataSource != null) {
            return globalSettingsDataSource;
        }
        k.Z("globalSettingsDataSource");
        throw null;
    }

    public final CoroutineScope getHoneyPotScope() {
        CoroutineScope coroutineScope = this.honeyPotScope;
        if (coroutineScope != null) {
            return coroutineScope;
        }
        k.Z("honeyPotScope");
        throw null;
    }

    public final HoneyScreenManager getHoneyScreenManager() {
        HoneyScreenManager honeyScreenManager = this.honeyScreenManager;
        if (honeyScreenManager != null) {
            return honeyScreenManager;
        }
        k.Z("honeyScreenManager");
        throw null;
    }

    public final HoneySharedData getHoneySharedData() {
        HoneySharedData honeySharedData = this.honeySharedData;
        if (honeySharedData != null) {
            return honeySharedData;
        }
        k.Z("honeySharedData");
        throw null;
    }

    public final HoneyWindowController getHoneyWindowController() {
        HoneyWindowController honeyWindowController = this.honeyWindowController;
        if (honeyWindowController != null) {
            return honeyWindowController;
        }
        k.Z("honeyWindowController");
        throw null;
    }

    public final LocatedAppBouncing getLocatedAppBouncing() {
        LocatedAppBouncing locatedAppBouncing = this.locatedAppBouncing;
        if (locatedAppBouncing != null) {
            return locatedAppBouncing;
        }
        k.Z("locatedAppBouncing");
        throw null;
    }

    public final NavigationModeSource getNavigationModeSource() {
        NavigationModeSource navigationModeSource = this.navigationModeSource;
        if (navigationModeSource != null) {
            return navigationModeSource;
        }
        k.Z("navigationModeSource");
        throw null;
    }

    public final NavigationSizeSource getNavigationSizeSource() {
        NavigationSizeSource navigationSizeSource = this.navigationSizeSource;
        if (navigationSizeSource != null) {
            return navigationSizeSource;
        }
        k.Z("navigationSizeSource");
        throw null;
    }

    public final h getPageOverlayMover() {
        h hVar = this.pageOverlayMover;
        if (hVar != null) {
            return hVar;
        }
        k.Z("pageOverlayMover");
        throw null;
    }

    public final PageReorder getPageReorder() {
        PageReorder pageReorder = this.pageReorder;
        if (pageReorder != null) {
            return pageReorder;
        }
        k.Z("pageReorder");
        throw null;
    }

    public final PreferenceDataSource getPreferenceDataSource() {
        PreferenceDataSource preferenceDataSource = this.preferenceDataSource;
        if (preferenceDataSource != null) {
            return preferenceDataSource;
        }
        k.Z("preferenceDataSource");
        throw null;
    }

    public final QuickOptionUtil getQuickOptionUtil() {
        QuickOptionUtil quickOptionUtil = this.quickOptionUtil;
        if (quickOptionUtil != null) {
            return quickOptionUtil;
        }
        k.Z("quickOptionUtil");
        throw null;
    }

    public final ResizableFrameHolder getResizableFrameHolder() {
        ResizableFrameHolder resizableFrameHolder = this.resizableFrameHolder;
        if (resizableFrameHolder != null) {
            return resizableFrameHolder;
        }
        k.Z("resizableFrameHolder");
        throw null;
    }

    public final SPayHandler getSPayHandler() {
        SPayHandler sPayHandler = this.sPayHandler;
        if (sPayHandler != null) {
            return sPayHandler;
        }
        k.Z("sPayHandler");
        throw null;
    }

    public final SALogging getSaLogging() {
        SALogging sALogging = this.saLogging;
        if (sALogging != null) {
            return sALogging;
        }
        k.Z("saLogging");
        throw null;
    }

    public final c getShowWidgetList() {
        c cVar = this.f6915r;
        if (cVar != null) {
            return cVar;
        }
        k.Z("showWidgetList");
        throw null;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6904e;
    }

    public final void h() {
        ArrayList arrayList = this.f6905h;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (obj instanceof l) {
                arrayList2.add(obj);
            }
        }
        if (!arrayList2.isEmpty()) {
            l lVar = (l) arrayList2.get(0);
            if (k.d(lVar.f26317y, "com.google.android.googlequicksearchbox") && lVar.a().getMediaPage().getValue().booleanValue()) {
                d dVar = ((l) arrayList2.get(0)).f26314u;
                if (dVar == null) {
                    k.Z("minusOnePageMover");
                    throw null;
                }
                dVar.f();
            }
        }
    }

    public final void i() {
        ArrayList arrayList = this.f6905h;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (obj instanceof l) {
                arrayList2.add(obj);
            }
        }
        if (!arrayList2.isEmpty()) {
            ArrayList arrayList3 = new ArrayList();
            for (Object obj2 : arrayList) {
                if (obj2 instanceof l) {
                    arrayList3.add(obj2);
                }
            }
            l lVar = (l) arrayList3.get(0);
            if (lVar.a().getMediaPage().getValue().booleanValue() && lVar.b()) {
                lVar.f26303j.gotoScreen(HomeScreen.Normal.INSTANCE);
                d dVar = lVar.f26314u;
                if (dVar == null) {
                    k.Z("minusOnePageMover");
                    throw null;
                }
                dVar.c();
                SALogging.insertEventLog$default((SALogging) lVar.C.getValue(), lVar.f26300e, SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.ENTER_MINUS_ONE_PAGE, 0L, null, null, 56, null);
            }
        }
    }

    @Override // com.honeyspace.ui.common.drag.DragAnimationOperator
    public final boolean isDragAnimRunning() {
        AnimatorSet animatorSet = this.f6911n;
        if (animatorSet != null) {
            return animatorSet.isRunning();
        }
        return false;
    }

    @Override // com.honeyspace.ui.common.ScreenView
    public final boolean isHomeScreenView() {
        return true;
    }

    @Override // com.honeyspace.ui.common.ScreenView
    public final boolean isHotSeatPotView() {
        return ScreenView.DefaultImpls.isHotSeatPotView(this);
    }

    @Override // com.honeyspace.ui.common.ScreenView
    public final boolean isWorkspacePotView() {
        return ScreenView.DefaultImpls.isWorkspacePotView(this);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        ArrayList arrayList = this.f6905h;
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (obj instanceof l) {
                arrayList2.add(obj);
            }
        }
        if (!arrayList2.isEmpty()) {
            ArrayList arrayList3 = new ArrayList();
            for (Object obj2 : arrayList) {
                if (obj2 instanceof l) {
                    arrayList3.add(obj2);
                }
            }
            d dVar = ((l) arrayList3.get(0)).f26314u;
            if (dVar == null) {
                k.Z("minusOnePageMover");
                throw null;
            }
            dVar.onAttachedToWindow();
        }
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0058  */
    /* JADX WARN: Code duplicated, block: B:27:0x0073  */
    /* JADX WARN: Code duplicated, block: B:30:0x007f  */
    /* JADX WARN: Code duplicated, block: B:47:0x008b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:48:? A[LOOP:0: B:28:0x0079->B:48:?, LOOP_END, SYNTHETIC] */
    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        boolean z2;
        if (motionEvent != null && MotionEventUtils.INSTANCE.isSPenButtonPressed(motionEvent)) {
            return true;
        }
        TouchController widgetResizeFrameTouchController = null;
        this.f6906i = null;
        if (motionEvent != null) {
            LogTagBuildersKt.info(this, "findControllerToHandleTouch ev = " + motionEvent.getAction());
            if (this.resizableFrameHolder != null) {
                if (QuickOptionUtil.Companion.isShowQuickOption() || !getResizableFrameHolder().isWidgetResizeShowing()) {
                    z2 = false;
                } else {
                    TouchController widgetResizeFrameTouchController2 = getResizableFrameHolder().getWidgetResizeFrameTouchController();
                    if (widgetResizeFrameTouchController2 != null ? widgetResizeFrameTouchController2.onControllerInterceptTouchEvent(motionEvent) : false) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                }
                if (!z2) {
                    while (r3.hasNext()) {
                        if (touchController.onControllerInterceptTouchEvent(motionEvent)) {
                            LogTagBuildersKt.info(this, "founded touch controller : " + touchController);
                            widgetResizeFrameTouchController = touchController;
                            break;
                        }
                    }
                } else {
                    widgetResizeFrameTouchController = getResizableFrameHolder().getWidgetResizeFrameTouchController();
                    LogTagBuildersKt.info(this, "founded touch controller : " + widgetResizeFrameTouchController);
                }
            } else {
                for (TouchController touchController : this.f6905h) {
                    if (touchController.onControllerInterceptTouchEvent(motionEvent)) {
                        LogTagBuildersKt.info(this, "founded touch controller : " + touchController);
                        widgetResizeFrameTouchController = touchController;
                        break;
                    }
                }
            }
        }
        this.f6906i = widgetResizeFrameTouchController;
        return (widgetResizeFrameTouchController != null) || !(this.honeyScreenManager == null || !getHoneyScreenManager().isOnStateTransition() || getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.HOME);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        TraceUtils.INSTANCE.setTag("HomeView onLayout", new f(this, z2, i6, i10, i11, i12));
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        Integer numValueOf = motionEvent != null ? Integer.valueOf(motionEvent.getAction()) : null;
        LogTagBuildersKt.info(this, "onTouch event = " + numValueOf + ", Touch controller: " + this.f6906i);
        TouchController touchController = this.f6906i;
        return touchController != null ? touchController.onControllerTouchEvent(motionEvent) : onInterceptTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public final void onWindowFocusChanged(boolean z2) {
        setSystemGestureExclusionRects((this.f6914q && z2) ? this.f6913p : o.f18313e);
        super.onWindowFocusChanged(z2);
    }

    public final void setAccessibilityUtils(AccessibilityUtils accessibilityUtils) {
        k.m(accessibilityUtils, "<set-?>");
        this.accessibilityUtils = accessibilityUtils;
    }

    public final void setContextPopupMenu(a aVar) {
        k.m(aVar, "<set-?>");
        this.contextPopupMenu = aVar;
    }

    public final void setDeXModeHelper(ClassicDexModeHelper classicDexModeHelper) {
        k.m(classicDexModeHelper, "<set-?>");
        this.deXModeHelper = classicDexModeHelper;
    }

    public final void setDefaultDispatcher(CoroutineDispatcher coroutineDispatcher) {
        k.m(coroutineDispatcher, "<set-?>");
        this.defaultDispatcher = coroutineDispatcher;
    }

    public final void setDisallowBackGesture(boolean z2) {
        this.f6914q = z2;
    }

    public final void setGlobalSettingsDataSource(GlobalSettingsDataSource globalSettingsDataSource) {
        k.m(globalSettingsDataSource, "<set-?>");
        this.globalSettingsDataSource = globalSettingsDataSource;
    }

    public final void setHoneyPotScope(CoroutineScope coroutineScope) {
        k.m(coroutineScope, "<set-?>");
        this.honeyPotScope = coroutineScope;
    }

    public final void setHoneyScreenManager(HoneyScreenManager honeyScreenManager) {
        k.m(honeyScreenManager, "<set-?>");
        this.honeyScreenManager = honeyScreenManager;
    }

    public final void setHoneySharedData(HoneySharedData honeySharedData) {
        k.m(honeySharedData, "<set-?>");
        this.honeySharedData = honeySharedData;
    }

    public final void setHoneyWindowController(HoneyWindowController honeyWindowController) {
        k.m(honeyWindowController, "<set-?>");
        this.honeyWindowController = honeyWindowController;
    }

    public final void setLocatedAppBouncing(LocatedAppBouncing locatedAppBouncing) {
        k.m(locatedAppBouncing, "<set-?>");
        this.locatedAppBouncing = locatedAppBouncing;
    }

    public final void setNavigationModeSource(NavigationModeSource navigationModeSource) {
        k.m(navigationModeSource, "<set-?>");
        this.navigationModeSource = navigationModeSource;
    }

    public final void setNavigationSizeSource(NavigationSizeSource navigationSizeSource) {
        k.m(navigationSizeSource, "<set-?>");
        this.navigationSizeSource = navigationSizeSource;
    }

    public final void setPageOverlayMover(h hVar) {
        k.m(hVar, "<set-?>");
        this.pageOverlayMover = hVar;
    }

    public final void setPageReorder(PageReorder pageReorder) {
        k.m(pageReorder, "<set-?>");
        this.pageReorder = pageReorder;
    }

    public final void setPreferenceDataSource(PreferenceDataSource preferenceDataSource) {
        k.m(preferenceDataSource, "<set-?>");
        this.preferenceDataSource = preferenceDataSource;
    }

    public final void setQuickOptionUtil(QuickOptionUtil quickOptionUtil) {
        k.m(quickOptionUtil, "<set-?>");
        this.quickOptionUtil = quickOptionUtil;
    }

    public final void setResizableFrameHolder(ResizableFrameHolder resizableFrameHolder) {
        k.m(resizableFrameHolder, "<set-?>");
        this.resizableFrameHolder = resizableFrameHolder;
    }

    public final void setSPayHandler(SPayHandler sPayHandler) {
        k.m(sPayHandler, "<set-?>");
        this.sPayHandler = sPayHandler;
    }

    public final void setSaLogging(SALogging sALogging) {
        k.m(sALogging, "<set-?>");
        this.saLogging = sALogging;
    }

    public final void setShowWidgetList(c cVar) {
        k.m(cVar, "<set-?>");
        this.f6915r = cVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v0 */
    /* JADX WARN: Type inference failed for: r10v1, types: [android.view.ViewGroup] */
    /* JADX WARN: Type inference failed for: r10v6 */
    /* JADX WARN: Type inference failed for: r1v5, types: [com.honeyspace.ui.honeypots.homescreen.presentation.HomeView, java.lang.Object] */
    /* JADX WARN: Type inference failed for: r22v0, types: [android.view.View, com.honeyspace.ui.honeypots.homescreen.presentation.HomeView] */
    /* JADX WARN: Type inference failed for: r4v2, types: [boolean] */
    /* JADX WARN: Type inference failed for: r6v1, types: [android.view.View] */
    @Override // com.honeyspace.ui.common.drag.DragAnimationOperator
    public final void startDrag(ArrayList arrayList, float f10, um.a aVar) {
        MultiSelectMode multiSelectMode;
        ?? r10 = this;
        k.m(arrayList, "dragItems");
        k.m(aVar, "updateDragAndDrop");
        if (arrayList.isEmpty()) {
            return;
        }
        int i6 = 0;
        View view = ((DragItem) arrayList.get(0)).getView();
        IconView iconView = view instanceof IconView ? (IconView) view : null;
        int i10 = 1;
        boolean z2 = arrayList.size() == 1 && !(iconView != null && (multiSelectMode = iconView.getMultiSelectMode()) != null && multiSelectMode.getVisibility());
        int i11 = 2;
        List shadowPosition$default = DragShadowBuilderWrapper.getShadowPosition$default(DragShadowBuilderWrapper.INSTANCE, getContext().getResources().getDisplayMetrics().density, 0.0f, 2, null);
        AnimatorSet animatorSet = new AnimatorSet();
        List listQ0 = m.Q0(arrayList);
        ArrayList arrayList2 = new ArrayList();
        Iterator it = listQ0.iterator();
        while (it.hasNext()) {
            View view2 = ((DragItem) it.next()).getView();
            if (view2 != null) {
                arrayList2.add(view2);
            }
        }
        int i12 = 0;
        for (Object obj : arrayList2) {
            int i13 = i12 + 1;
            if (i12 < 0) {
                uh.a.k0();
                throw null;
            }
            final ?? r11 = (View) obj;
            int[] iArr = new int[i11];
            r11.getLocationOnScreen(iArr);
            final PointF pointF = new PointF();
            PointF pointF2 = r11 instanceof OutlineBitmapProvider ? new PointF(((OutlineBitmapProvider) r11).getCenterPosition()) : new PointF(r11.getWidth() / 2.0f, r11.getHeight() / 2.0f);
            pointF.x = pointF2.x;
            pointF.y = pointF2.y;
            int size = (arrayList.size() - i10) - i12;
            PointF pointF3 = shadowPosition$default.size() > size ? (PointF) shadowPosition$default.get(size) : null;
            ViewExtensionKt.removeFromParent(r11);
            r11.setElevation(f10);
            r10.addView(r11);
            IconView iconView2 = r11 instanceof IconView ? (IconView) r11 : null;
            if (iconView2 != null) {
                iconView2.onStartDragAnimation();
            }
            float[] fArr = new float[i11];
            // fill-array-data instruction
            fArr[0] = 0.0f;
            fArr[1] = 1.0f;
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(fArr);
            DragVIProvider.DragTransition dragTransition = DragVIProvider.DragTransition.INSTANCE;
            valueAnimatorOfFloat.setDuration(dragTransition.getDuration());
            valueAnimatorOfFloat.setInterpolator(dragTransition.getInterpolator());
            final float f11 = iArr[i6];
            final float f12 = iArr[i10];
            final PointF dragLocationPointF = getDragLocationPointF();
            final ?? r12 = getLayoutDirection() == i10 ? i10 : i6;
            AnimatorSet animatorSet2 = animatorSet;
            List list = shadowPosition$default;
            final PointF pointF4 = pointF3;
            valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: xb.c
                @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                    HomeView.a(this.f25299e, r11, dragLocationPointF, r12, this, f11, f12, pointF4, pointF, valueAnimator);
                }
            });
            ValueAnimator valueAnimatorE = e(r11, pointF, DragVIProvider.DragScaleDown.INSTANCE, pointF3);
            ValueAnimator valueAnimatorE2 = e(r11, pointF, DragVIProvider.DragScaleUp.INSTANCE, pointF3);
            if ((r11 instanceof SpannableView) || z2) {
                animatorSet2.play(valueAnimatorOfFloat);
            } else {
                animatorSet2.play(valueAnimatorE).after(valueAnimatorE.getStartDelay()).after(valueAnimatorOfFloat);
                animatorSet2.play(valueAnimatorE2).after(valueAnimatorE);
            }
            animatorSet = animatorSet2;
            i12 = i13;
            i11 = 2;
            shadowPosition$default = list;
            i6 = 0;
            i10 = 1;
            r10 = this;
        }
        ?? r13 = r10;
        AnimatorSet animatorSet3 = animatorSet;
        animatorSet3.addListener(new r8.h(r13, aVar, 3, arrayList));
        animatorSet3.start();
        r13.f6911n = animatorSet3;
    }

    @Override // android.view.View
    public final String toString() {
        return super.toString() + " - visibility:" + getVisibility() + ", alpha:" + getAlpha();
    }
}
