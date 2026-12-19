package com.honeyspace.gesture.overlaywindow;

import android.animation.Animator;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RectF;
import android.hardware.display.DisplayManager;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.FrameLayout;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowType;
import com.honeyspace.gesture.presentation.EmptyMessagePanel;
import com.honeyspace.gesture.presentation.GestureTaskListView;
import com.honeyspace.gesture.presentation.GestureViewInterface;
import com.honeyspace.gesture.recentinteraction.LeashSizeCalculator;
import com.honeyspace.gesture.recentinteraction.TaskViewMoveListener;
import com.honeyspace.gesture.usecase.TopTaskUseCase;
import com.honeyspace.gesture.utils.LaunchTaskHelper;
import com.honeyspace.sdk.source.entity.TaskViewInfo;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.util.GroupTask;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.List;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class LeashOverlayWindowImpl implements OverlayWindow, LogTag {
    private final Context context;
    private GestureViewInterface gestureView;
    private final LaunchTaskHelper launchTaskHelper;
    private FrameLayout rootView;
    private final String tag;
    private final TopTaskUseCase topTaskUseCase;
    private final WindowManager windowManager;

    @Inject
    public LeashOverlayWindowImpl(@ApplicationContext Context context, LaunchTaskHelper launchTaskHelper, TopTaskUseCase topTaskUseCase) {
        k.m(context, "context");
        k.m(launchTaskHelper, "launchTaskHelper");
        k.m(topTaskUseCase, "topTaskUseCase");
        this.context = context;
        this.launchTaskHelper = launchTaskHelper;
        this.topTaskUseCase = topTaskUseCase;
        this.tag = "LeashOverlayWindowImpl";
        Object systemService = context.getSystemService((Class<Object>) WindowManager.class);
        k.l(systemService, "context.getSystemService…indowManager::class.java)");
        this.windowManager = (WindowManager) systemService;
    }

    private final Context createWindowContext() {
        Context contextCreateWindowContext = this.context.createWindowContext(((DisplayManager) this.context.getSystemService(DisplayManager.class)).getDisplay(0), 2, null);
        k.l(contextCreateWindowContext, "context.createWindowCont…           null\n        )");
        return contextCreateWindowContext;
    }

    public static /* synthetic */ WindowManager.LayoutParams getOverlayWindowParams$default(LeashOverlayWindowImpl leashOverlayWindowImpl, int i6, int i10, int i11, Object obj) {
        if ((i11 & 1) != 0) {
            i6 = -1;
        }
        if ((i11 & 2) != 0) {
            i10 = -1;
        }
        return leashOverlayWindowImpl.getOverlayWindowParams(i6, i10);
    }

    public final void addGestureTaskOverlay() {
        if (this.rootView != null) {
            return;
        }
        LogTagBuildersKt.info(this, "addGestureTaskOverlay");
        FrameLayout frameLayout = new FrameLayout(createWindowContext()) { // from class: com.honeyspace.gesture.overlaywindow.LeashOverlayWindowImpl.addGestureTaskOverlay.2
            @Override // android.view.View
            public void onConfigurationChanged(Configuration configuration) {
                super.onConfigurationChanged(configuration);
                LogTagBuildersKt.info(LeashOverlayWindowImpl.this, "onConfigurationChanged");
                GestureViewInterface gestureViewInterface = LeashOverlayWindowImpl.this.gestureView;
                GestureTaskListView gestureTaskListView = gestureViewInterface instanceof GestureTaskListView ? (GestureTaskListView) gestureViewInterface : null;
                if (gestureTaskListView != null) {
                    gestureTaskListView.reload();
                }
            }
        };
        this.rootView = frameLayout;
        frameLayout.setClipChildren(false);
        WindowManager windowManager = this.windowManager;
        FrameLayout frameLayout2 = this.rootView;
        if (frameLayout2 != null) {
            windowManager.addView(frameLayout2, getOverlayWindowParams(1, 1));
        } else {
            k.Z("rootView");
            throw null;
        }
    }

    @Override // com.honeyspace.gesture.overlaywindow.OverlayWindow
    public void addOverlayWindow(int i6, int i10, int i11) {
    }

    public final void animateToRecentViewPositions(TaskViewInfo taskViewInfo) {
        k.m(taskViewInfo, "taskViewInfo");
        GestureViewInterface gestureViewInterface = this.gestureView;
        if (gestureViewInterface != null) {
            if (gestureViewInterface != null) {
                gestureViewInterface.animateToRecentViewPositions(taskViewInfo);
            }
        } else {
            LogTagBuildersKt.warn(this, "Gesture overlayWindow already detached from window. doOnEnd Recents enter Anim");
            Animator recentEnterAnimator = taskViewInfo.getRecentEnterAnimation().getRecentEnterAnimator();
            recentEnterAnimator.setDuration(0L);
            recentEnterAnimator.start();
        }
    }

    public final void appearTaskList(boolean z2) {
        GestureViewInterface gestureViewInterface = this.gestureView;
        if (gestureViewInterface != null) {
            gestureViewInterface.requestAppearTaskList(z2, null);
        }
    }

    public final void createAndAddGestureView(Point point, int i6, RectF rectF, boolean z2, boolean z3, boolean z9, List<GroupTask> list, TaskViewMoveListener taskViewMoveListener, boolean z10, MotionEvent motionEvent, LeashSizeCalculator leashSizeCalculator) {
        k.m(point, "displaySize");
        k.m(rectF, "fromLeashRect");
        k.m(list, "taskList");
        k.m(taskViewMoveListener, "taskViewMoveListener");
        k.m(leashSizeCalculator, "leashSizeCalculator");
        if (this.gestureView != null) {
            LogTagBuildersKt.info(this, "overlayWindow already attached.");
            return;
        }
        if (this.rootView == null) {
            LogTagBuildersKt.info(this, "createAndAddGestureView, rootView is not initialized");
            addGestureTaskOverlay();
        }
        if (rectF.isEmpty()) {
            LogTagBuildersKt.warn(this, "fromLeashRect is empty.");
        }
        if (z2 && list.isEmpty()) {
            this.gestureView = new EmptyMessagePanel(this.context, taskViewMoveListener, point);
        } else {
            GestureTaskListView gestureTaskListView = new GestureTaskListView(this.context, rectF, this.launchTaskHelper, this.topTaskUseCase, i6, z3, z2, taskViewMoveListener, point, z10, leashSizeCalculator);
            this.gestureView = gestureTaskListView;
            gestureTaskListView.addViewList(list);
        }
        LogTagBuildersKt.info(this, "createAndAddGestureView : " + this.gestureView);
        if (this.gestureView != null) {
            WindowManager windowManager = this.windowManager;
            FrameLayout frameLayout = this.rootView;
            if (frameLayout == null) {
                k.Z("rootView");
                throw null;
            }
            windowManager.updateViewLayout(frameLayout, getOverlayWindowParams$default(this, 0, 0, 3, null));
            FrameLayout frameLayout2 = this.rootView;
            if (frameLayout2 == null) {
                k.Z("rootView");
                throw null;
            }
            Object obj = this.gestureView;
            k.k(obj, "null cannot be cast to non-null type android.view.ViewGroup");
            frameLayout2.addView((ViewGroup) obj);
        }
        GestureViewInterface gestureViewInterface = this.gestureView;
        if (gestureViewInterface != null) {
            gestureViewInterface.requestAppearTaskList(z9, motionEvent);
        }
    }

    public final void disappearTaskListWithAnimation() {
        GestureViewInterface gestureViewInterface = this.gestureView;
        if (gestureViewInterface != null) {
            gestureViewInterface.disappearTaskListWithAnimation();
        }
    }

    public final Context getContext() {
        return this.context;
    }

    public final WindowManager.LayoutParams getOverlayWindowParams(int i6, int i10) {
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(0, 0, -3);
        layoutParams.semAddExtensionFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND);
        layoutParams.semAddExtensionFlags(67108864);
        layoutParams.type = WindowType.TYPE_TRANSIENT_LAUNCH_OVERLAY;
        layoutParams.flags = 264;
        layoutParams.alpha = 1.0f;
        layoutParams.setTitle("RecentsTransitionOverlay");
        layoutParams.width = i6;
        layoutParams.height = i10;
        layoutParams.gravity = 80;
        layoutParams.setFitInsetsTypes(0);
        layoutParams.layoutInDisplayCutoutMode = 3;
        return layoutParams;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final int getTargetTaskRecyclerViewPosition() {
        GestureViewInterface gestureViewInterface = this.gestureView;
        if (gestureViewInterface != null) {
            return gestureViewInterface.getTargetTaskRecyclerViewPosition();
        }
        return 0;
    }

    public final boolean isContentsAppeared() {
        GestureViewInterface gestureViewInterface = this.gestureView;
        if (gestureViewInterface != null) {
            return gestureViewInterface.isTaskListAppeared();
        }
        return false;
    }

    public final boolean isCreatedFromHome() {
        GestureViewInterface gestureViewInterface = this.gestureView;
        if (gestureViewInterface != null) {
            return gestureViewInterface.isCreatedFromHome();
        }
        return false;
    }

    public final boolean isCreatedGestureView() {
        return this.gestureView != null;
    }

    public final void move(MotionEvent motionEvent, Rect rect, boolean z2) {
        k.m(motionEvent, "motionEvent");
        k.m(rect, "topDrawnRect");
        GestureViewInterface gestureViewInterface = this.gestureView;
        if (gestureViewInterface != null) {
            gestureViewInterface.move(motionEvent, rect, z2);
        }
    }

    public final void onStartQuickSwitchLaunchTask(float f10, MotionEvent motionEvent) {
        k.m(motionEvent, "motionEvent");
        GestureViewInterface gestureViewInterface = this.gestureView;
        if (gestureViewInterface != null) {
            gestureViewInterface.onStartQuickSwitchLaunchTask(f10, motionEvent);
        }
    }

    public final void onStartQuickSwitchWithThreeFinger(boolean z2) {
        GestureViewInterface gestureViewInterface = this.gestureView;
        if (gestureViewInterface != null) {
            gestureViewInterface.onStartQuickSwitchWithThreeFinger(z2);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.gesture.overlaywindow.OverlayWindow
    public void removeOverlayWindow() {
        LogTagBuildersKt.info(this, "removeGestureTaskListView : " + this.gestureView);
        FrameLayout frameLayout = this.rootView;
        if (frameLayout == null) {
            LogTagBuildersKt.warn(this, "rootView is not initialized.");
            GestureViewInterface gestureViewInterface = this.gestureView;
            if (gestureViewInterface != null) {
                gestureViewInterface.clear();
            }
            this.gestureView = null;
            return;
        }
        WindowManager windowManager = this.windowManager;
        if (frameLayout == null) {
            k.Z("rootView");
            throw null;
        }
        windowManager.updateViewLayout(frameLayout, getOverlayWindowParams(1, 1));
        GestureViewInterface gestureViewInterface2 = this.gestureView;
        if (gestureViewInterface2 != 0) {
            gestureViewInterface2.clear();
            FrameLayout frameLayout2 = this.rootView;
            if (frameLayout2 == null) {
                k.Z("rootView");
                throw null;
            }
            frameLayout2.removeView((View) gestureViewInterface2);
        }
        this.gestureView = null;
    }

    public final void sendActionDownTouchEvent(MotionEvent motionEvent) {
        k.m(motionEvent, "motionEvent");
        LogTagBuildersKt.info(this, "sendActionDownTouchEvent : " + motionEvent);
        GestureViewInterface gestureViewInterface = this.gestureView;
        if (gestureViewInterface != null) {
            gestureViewInterface.onActionDownEvent(motionEvent);
        }
    }

    @Override // com.honeyspace.gesture.overlaywindow.OverlayWindow
    public void updateOverlayWindow() {
    }
}
