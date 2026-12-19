package com.samsung.app.honeyspace.edge.controller.traystate;

import android.animation.ValueAnimator;
import android.app.KeyguardManager;
import android.content.Context;
import android.content.Intent;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Message;
import android.os.Trace;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.Display;
import android.view.GestureDetector;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.view.animation.AnimationSet;
import android.view.animation.TranslateAnimation;
import android.widget.RelativeLayout;
import com.samsung.android.cocktailbar.SemCocktailBarManager;
import com.samsung.android.widget.SemHoverPopupWindow;
import com.samsung.app.honeyspace.edge.controller.blur.CocktailBlurManager;
import com.samsung.app.honeyspace.edge.ui.view.TriggerView;
import com.sec.android.app.launcher.R;
import hk.j;
import hk.q;
import hk.t;
import hk.u;
import hk.y;
import java.lang.ref.WeakReference;
import xd.i0;

/* JADX INFO: loaded from: classes2.dex */
public class TrayStateTrigger extends AbstractTrayState implements View.OnHoverListener {
    private static final int MSG_CHECK_FOR_LONG_PRESS = 2;
    private static final int MSG_START_LONG_PRESS = 3;
    private static final int MSG_TRIGGER_EXPAND = 1;
    private static final int MSG_UPDATE_TRIGGER_VISIBILITY = 0;
    private static final boolean SAFE_DEBUG = hi.a.P0();
    private static final int START_ANIMATION_APPEAR_MS = 200;
    private static final int START_ANIMATION_EXPANSION_MS = 233;
    private static final String TAG = "Edge.TrayStateTrigger";
    private static final int TRIGGER_OPEN_THRESHOLD_TO_MAIN_SCREEN = 34;
    private static final int UPDATE_TRIGGER_DELAY_MS = 100;
    private static final int UPDATE_TRIGGER_DELAY_WHEN_COLLAPSED_MS = 500;
    private static final int UPDATE_TRIGGER_DELAY_WHEN_ENTER_MS = 250;
    private boolean mActionDownDispatched;
    private final PointF mCurPosition;
    private final GestureDetector mGestureDetector;
    private final GestureDetector.OnGestureListener mGestureListener;
    private final Handler mHandler;
    private boolean mHasPerformedLongPress;
    private boolean mIsFlinged;
    private boolean mIsOverStartThreshold;
    private boolean mIsOverThreshold;
    private boolean mLastIsValidEvent;
    private final LauncherChecker mLauncherChecker;
    private final Point mLongPressPoint;
    private final Rect mRawTouchRegion;
    private PointF mStartPosition;
    private AbstractTouchFilter mTouchFilter;
    private final Rect mTouchRegion;
    private ValueAnimator mTriggerExpansionAnim;
    private final Rect mWindowRect;

    public static class InnerHandler extends Handler {
        private final WeakReference<TrayStateTrigger> mTrayState;

        public InnerHandler(TrayStateTrigger trayStateTrigger) {
            this.mTrayState = new WeakReference<>(trayStateTrigger);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            TrayStateTrigger trayStateTrigger = this.mTrayState.get();
            if (trayStateTrigger == null) {
                return;
            }
            super.handleMessage(message);
            int i6 = message.what;
            if (i6 == 0) {
                trayStateTrigger.showTriggerView();
                return;
            }
            int i10 = 1;
            if (i6 == 1) {
                trayStateTrigger.animTriggerExpansion(message.arg1, ((Boolean) message.obj).booleanValue());
                return;
            }
            if (i6 == 2) {
                trayStateTrigger.performLongClick();
                return;
            }
            if (i6 == 3 && trayStateTrigger.mHasPerformedLongPress) {
                if (trayStateTrigger.mRequestor.getHanderDragView() == null) {
                    trayStateTrigger.mRequestor.initHandlerDragView();
                }
                bl.c handerDragView = trayStateTrigger.mRequestor.getHanderDragView();
                int i11 = trayStateTrigger.mLongPressPoint.x;
                int i12 = trayStateTrigger.mLongPressPoint.y;
                handerDragView.f3900m = k9.c.F(handerDragView.f3898k);
                Context context = handerDragView.f3898k;
                handerDragView.f3901n = y.n(context, k9.c.L(context));
                Context context2 = handerDragView.f3898k;
                handerDragView.f3902o = y.n(context2, k9.c.M(context2));
                handerDragView.f3894e = System.currentTimeMillis();
                Log.i("Edge.HandlerDragView", "long press handle show");
                if (handerDragView.f3896i) {
                    Log.i("Edge.HandlerDragView", "already show");
                    return;
                }
                int i13 = 0;
                if (k9.c.F(handerDragView.getContext()) == 1) {
                    handerDragView.f3895h = new bl.d(handerDragView.getContext(), i10);
                } else {
                    handerDragView.f3895h = new bl.d(handerDragView.getContext(), i13);
                }
                bl.d dVar = handerDragView.f3895h;
                dVar.f3892o = handerDragView.f3903p;
                int i14 = dVar.f3904p;
                Context context3 = dVar.f3878a;
                switch (i14) {
                    case 0:
                        handerDragView.removeAllViewsInLayout();
                        View viewInflate = LayoutInflater.from(context3).inflate(R.layout.handler_drag_layout_left, handerDragView);
                        dVar.f3879b = viewInflate;
                        RelativeLayout relativeLayout = (RelativeLayout) viewInflate.findViewById(R.id.handler_layout);
                        dVar.f3880c = relativeLayout;
                        dVar.f3881d = relativeLayout.findViewById(R.id.handler_img);
                        dVar.b();
                        dVar.f3879b.setAlpha(1.0f);
                        break;
                    default:
                        handerDragView.removeAllViewsInLayout();
                        View viewInflate2 = LayoutInflater.from(context3).inflate(R.layout.handler_drag_layout_right, handerDragView);
                        dVar.f3879b = viewInflate2;
                        RelativeLayout relativeLayout2 = (RelativeLayout) viewInflate2.findViewById(R.id.handler_layout);
                        dVar.f3880c = relativeLayout2;
                        dVar.f3881d = relativeLayout2.findViewById(R.id.handler_img);
                        dVar.b();
                        dVar.f3879b.setAlpha(1.0f);
                        break;
                }
                bl.d dVar2 = handerDragView.f3895h;
                Point point = dVar2.f3883f;
                point.x = i11;
                point.y = i12;
                dVar2.f3887j = y.c(dVar2.f3878a) - dVar2.f3886i;
                handerDragView.f3896i = true;
                handerDragView.setVisibility(0);
                handerDragView.f3897j = true;
            }
        }
    }

    public TrayStateTrigger(Context context, ITrayStateRequestor iTrayStateRequestor) {
        super(context, iTrayStateRequestor);
        this.mCurPosition = new PointF();
        this.mWindowRect = new Rect();
        this.mIsOverThreshold = false;
        this.mTouchRegion = new Rect();
        this.mRawTouchRegion = new Rect();
        this.mIsFlinged = false;
        this.mHasPerformedLongPress = false;
        this.mLongPressPoint = new Point();
        this.mActionDownDispatched = false;
        GestureDetector.OnGestureListener onGestureListener = new GestureDetector.OnGestureListener() { // from class: com.samsung.app.honeyspace.edge.controller.traystate.TrayStateTrigger.1
            @Override // android.view.GestureDetector.OnGestureListener
            public boolean onDown(MotionEvent motionEvent) {
                return false;
            }

            @Override // android.view.GestureDetector.OnGestureListener
            public boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f10, float f11) {
                if (TrayStateTrigger.this.mTouchFilter == null) {
                    return false;
                }
                if (TrayStateTrigger.this.mTouchFilter.onFling(motionEvent, motionEvent2, f10, f11)) {
                    return true;
                }
                float rawX = motionEvent2.getRawX() - motionEvent.getRawX();
                float rawY = motionEvent2.getRawY() - motionEvent.getRawY();
                if (!TrayStateTrigger.this.mIsOverStartThreshold && TrayStateTrigger.this.mRequestor.getInjector() != null && rawX < 20.0f && rawY < 20.0f) {
                    TrayStateTrigger.this.mRequestor.getInjector().forceInject(motionEvent);
                    TrayStateTrigger.this.mRequestor.getInjector().forceInject(motionEvent2);
                }
                return false;
            }

            @Override // android.view.GestureDetector.OnGestureListener
            public void onLongPress(MotionEvent motionEvent) {
            }

            @Override // android.view.GestureDetector.OnGestureListener
            public boolean onScroll(MotionEvent motionEvent, MotionEvent motionEvent2, float f10, float f11) {
                return false;
            }

            @Override // android.view.GestureDetector.OnGestureListener
            public void onShowPress(MotionEvent motionEvent) {
            }

            @Override // android.view.GestureDetector.OnGestureListener
            public boolean onSingleTapUp(MotionEvent motionEvent) {
                if (TrayStateTrigger.this.mRequestor.getInjector() == null) {
                    return false;
                }
                TrayStateTrigger.this.mRequestor.getInjector().inject(motionEvent);
                return false;
            }
        };
        this.mGestureListener = onGestureListener;
        this.mGestureDetector = new GestureDetector(this.mContext, onGestureListener);
        this.mHandler = new InnerHandler(this);
        this.mLauncherChecker = new LauncherChecker();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void animTriggerExpansion(int i6, boolean z2) {
        ValueAnimator valueAnimator = this.mTriggerExpansionAnim;
        if (valueAnimator != null && valueAnimator.isRunning()) {
            this.mTriggerExpansionAnim.end();
            this.mTriggerExpansionAnim = null;
        }
        Context context = this.mContext;
        int iQ = (int) (k9.c.Q(context, k9.c.P(context)) * hk.f.b().f13878c);
        if (this.mRequestor.getTriggerLayout().getVisibility() == 8) {
            Log.i(TAG, "animTriggerExpansion : view is gone");
            TriggerView triggerLayout = this.mRequestor.getTriggerLayout();
            ViewGroup.LayoutParams layoutParams = triggerLayout.getLayoutParams();
            layoutParams.width = iQ;
            triggerLayout.setLayoutParams(layoutParams);
            return;
        }
        int i10 = this.mRequestor.getTriggerLayout().getLayoutParams().width;
        if (z2) {
            iQ *= i6;
        }
        if (i10 == iQ) {
            android.support.v4.media.e.x("animTriggerExpansion : width is same ", iQ, TAG);
            return;
        }
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(i10, iQ);
        this.mTriggerExpansionAnim = valueAnimatorOfFloat;
        valueAnimatorOfFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.samsung.app.honeyspace.edge.controller.traystate.g
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator2) {
                this.f8007e.lambda$animTriggerExpansion$0(valueAnimator2);
            }
        });
        this.mTriggerExpansionAnim.setDuration(233L);
        this.mTriggerExpansionAnim.setInterpolator(u.f13913a);
        this.mTriggerExpansionAnim.start();
    }

    private void checkForLongClick(MotionEvent motionEvent) {
        if (isLongClickPossible()) {
            hi.a.X0(0, this.mRequestor.getTriggerLayout());
            this.mHasPerformedLongPress = false;
            this.mLongPressPoint.set((int) motionEvent.getRawX(), (int) motionEvent.getRawY());
            this.mHandler.removeMessages(2);
            this.mHandler.sendEmptyMessageDelayed(2, 500L);
            return;
        }
        Log.i(TAG, "Long click is disabled " + k9.c.o0(this.mContext) + " " + this.mRequestor.getTriggerLayout().getVisibility() + " " + hi.a.f13677c);
    }

    private void endPerformanceTrace() {
        if (xj.a.f25737x && this.mActionDownDispatched) {
            Trace.beginSection("TRACE BASE :" + System.currentTimeMillis());
            this.mActionDownDispatched = false;
            Trace.endSection();
        }
    }

    private void expandTrigger() {
        this.mHandler.removeMessages(1);
        Handler handler = this.mHandler;
        handler.sendMessageDelayed(handler.obtainMessage(1, 2, 0, Boolean.TRUE), 300L);
    }

    private void finishHandleDragView(MotionEvent motionEvent) {
        if (this.mRequestor.getHanderDragView() != null) {
            this.mRequestor.getHanderDragView().a((int) motionEvent.getRawX(), (int) motionEvent.getRawY());
        }
        removeLongPressCallback();
    }

    private void initActiveAreaPolicy(MotionEvent motionEvent) {
        this.mHandler.removeMessages(0);
        if (this.mRequestor.getEdgeArea() == 0) {
            this.mRequestor.getPanelContainerController().getPanelContainer().setTranslationX(-getTranslationX());
            this.mTouchFilter = new LeftTouchFilter(this.mContext, this.mRequestor);
        } else {
            this.mRequestor.getPanelContainerController().getPanelContainer().setTranslationX(getTranslationX());
            this.mTouchFilter = new RightTouchFilter(this.mContext, this.mRequestor);
        }
        this.mStartPosition = new PointF(motionEvent.getRawX(), motionEvent.getRawY());
        this.mPrevBlurBasePosition = new PointF(motionEvent.getRawX(), motionEvent.getRawY());
        this.mTouchFilter.setStartPosition(this.mStartPosition);
        this.mTouchFilter.setPrevBlurBasePosition(this.mPrevBlurBasePosition);
        this.mIsOverThreshold = false;
        this.mIsFlinged = false;
    }

    private void injectTouch(MotionEvent motionEvent) {
        if (this.mRequestor.getInjector() != null) {
            this.mRequestor.getInjector().inject(motionEvent);
        }
    }

    private void injectionFinished() {
        Log.i(TAG, "injecteion finished");
        animCollapseWindow(1);
        this.mLauncherChecker.reset();
    }

    private void injectionStarted() {
        Log.i(TAG, "injecteion started");
        this.mRequestor.requestTrayState(0);
        notifyPanelVisibilityChanged(2);
        setCollapseWindow();
    }

    private boolean isLongClickPossible() {
        KeyguardManager keyguardManager = (KeyguardManager) this.mContext.getSystemService("keyguard");
        return k9.c.o0(this.mContext) && this.mRequestor.getTriggerLayout().getVisibility() == 0 && !hi.a.f13677c && (keyguardManager == null || !(hi.a.N0(keyguardManager) || keyguardManager.isDeviceLocked()));
    }

    private boolean isMovingHandleDragView() {
        return this.mHasPerformedLongPress && this.mRequestor.getHanderDragView() != null;
    }

    private boolean isOpenByMouse(MotionEvent motionEvent) {
        return motionEvent.getToolType(0) == 3 && motionEvent.getAction() == 1 && this.mRequestor.getHanderDragView() == null && !this.mIsOverThreshold && !this.mIsFlinged;
    }

    private boolean isOverOpenThreshold(MotionEvent motionEvent) {
        return !this.mIsOverStartThreshold && Math.abs(motionEvent.getRawX() - this.mStartPosition.x) > 34.0f;
    }

    private boolean isTouchInject(MotionEvent motionEvent) {
        AbstractTouchFilter abstractTouchFilter = this.mTouchFilter;
        if (abstractTouchFilter == null || abstractTouchFilter.isValidEvent() || this.mLauncherChecker.isLauncher(this.mContext)) {
            return false;
        }
        removeLongPressCallback();
        injectTouch(motionEvent);
        int action = motionEvent.getAction();
        if (action == 1 || action == 3) {
            injectionFinished();
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$animTriggerExpansion$0(ValueAnimator valueAnimator) {
        float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        TriggerView triggerLayout = this.mRequestor.getTriggerLayout();
        ViewGroup.LayoutParams layoutParams = triggerLayout.getLayoutParams();
        layoutParams.width = (int) fFloatValue;
        triggerLayout.setLayoutParams(layoutParams);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$requestSystemKeyEvent$3(boolean z2) {
        requestSystemKeyEvent(3, z2);
        requestSystemKeyEvent(187, z2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$setTriggerClickListener$1(View view) {
        openTrayInAccessibility();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean lambda$setTriggerClickListener$2(View view, int i6, KeyEvent keyEvent) {
        if (i6 != 66 || 1 != keyEvent.getAction()) {
            return false;
        }
        openTrayInAccessibility();
        return false;
    }

    private void openTrayInAccessibility() {
        Log.i(TAG, "Accessibility on");
        this.mRequestor.getWindow().getDecorView().setAlpha(0.0f);
        hi.a.l1(this.mContext);
        updateFullScreenWindow();
        animExtendWindow();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void performLongClick() {
        this.mRequestor.getWindow().getDecorView().getHitRect(this.mWindowRect);
        Rect rect = this.mWindowRect;
        PointF pointF = this.mCurPosition;
        if (!rect.contains((int) pointF.x, (int) pointF.y)) {
            Log.i(TAG, "Long click is disabled " + this.mTouchRegion.toString() + " " + this.mWindowRect.toString());
            return;
        }
        this.mHasPerformedLongPress = true;
        this.mRequestor.getTriggerLayout().setVisibility(8);
        this.mRequestor.getTriggerContainer().findViewById(R.id.trigger_layout_container).setVisibility(8);
        this.mRequestor.getDragContainer().setVisibility(8);
        ITrayStateRequestor iTrayStateRequestor = this.mRequestor;
        WindowManager.LayoutParams windowParam = iTrayStateRequestor.getWindowParam();
        windowParam.width = -1;
        windowParam.x = 1;
        windowParam.y = 1;
        windowParam.flags = (windowParam.flags & (-3) & (-131073)) | 8;
        windowParam.height = -1;
        iTrayStateRequestor.requestUpdateWindowParam(windowParam);
        Handler handler = this.mHandler;
        handler.sendMessageDelayed(handler.obtainMessage(3), 0L);
        hi.a.l1(this.mContext);
    }

    private void processActionMove(MotionEvent motionEvent) {
        this.mIsOverThreshold = this.mTouchFilter.onMove(motionEvent, this.mIsOverThreshold);
        this.mCurPosition.set(motionEvent.getX(), motionEvent.getY());
        if (this.mTouchFilter.isValidEvent() || this.mLauncherChecker.isLauncher(this.mContext) || !this.mRawTouchRegion.contains((int) motionEvent.getRawX(), (int) motionEvent.getRawY())) {
            return;
        }
        injectTouch(motionEvent);
        removeLongPressCallback();
        if (this.mLastIsValidEvent) {
            this.mLastIsValidEvent = false;
            injectionStarted();
        }
    }

    private void processHoverEvent(MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action == 9) {
            setTooltipDirection();
            expandTrigger();
        } else {
            if (action != 10) {
                return;
            }
            collapseTrigger();
        }
    }

    /* JADX WARN: Code duplicated, block: B:22:0x003a  */
    /* JADX WARN: Code duplicated, block: B:24:0x0041  */
    /* JADX WARN: Code duplicated, block: B:25:0x0046  */
    /* JADX WARN: Code duplicated, block: B:33:0x005a  */
    private boolean processTouchEvent(MotionEvent motionEvent) {
        Object objInvokeNormalMethod;
        int action = motionEvent.getAction();
        if (action == 0) {
            collapseTrigger();
            checkForLongClick(motionEvent);
            initActiveAreaPolicy(motionEvent);
            this.mTouchFilter.setValidEvent(true);
            if (this.mRequestor.getInjector() != null) {
                this.mRequestor.getInjector().setDownEvent(motionEvent);
            }
            this.mLastIsValidEvent = true;
            this.mIsOverStartThreshold = false;
            this.mTouchFilter.setIsOverStartThreshold(false);
            hi.a.l1(this.mContext);
            this.mLauncherChecker.setResumedCn(this.mContext);
            if (uh.a.f24090i == null) {
                uh.a.f24090i = new bk.a(13);
            }
            bk.a aVar = uh.a.f24090i;
            Context context = this.mContext;
            aVar.getClass();
            SemCocktailBarManager semCocktailBarManagerE = hi.a.E(context);
            hi.a.f13678d = (((semCocktailBarManagerE != null && (objInvokeNormalMethod = aVar.invokeNormalMethod(semCocktailBarManagerE, "getSystemBarAppearance")) != null) ? ((Integer) objInvokeNormalMethod).intValue() : 0) & 16) != 0;
        } else if (action == 1) {
            finishHandleDragView(motionEvent);
            if (this.mLastIsValidEvent) {
                if ((!this.mIsOverThreshold || this.mIsFlinged) && this.mRequestor.getHanderDragView() == null) {
                    if (this.mIsFlinged) {
                        updateFullScreenWindow();
                    }
                    animExtendWindow();
                } else {
                    notifyPanelVisibilityChanged(2);
                    animCollapseWindow();
                }
                resetTouch();
                hi.a.X0(1, this.mRequestor.getTriggerLayout());
            } else {
                resetTouch();
            }
        } else if (action != 2) {
            if (action == 3) {
                finishHandleDragView(motionEvent);
                if (this.mLastIsValidEvent) {
                    resetTouch();
                } else {
                    if (this.mIsOverThreshold) {
                        if (this.mIsFlinged) {
                            updateFullScreenWindow();
                        }
                        animExtendWindow();
                    } else {
                        if (this.mIsFlinged) {
                            updateFullScreenWindow();
                        }
                        animExtendWindow();
                    }
                    resetTouch();
                    hi.a.X0(1, this.mRequestor.getTriggerLayout());
                }
            }
        } else {
            if (this.mTouchFilter == null) {
                return false;
            }
            if (isMovingHandleDragView()) {
                this.mRequestor.getHanderDragView().dispatchTouchEvent(motionEvent);
            } else {
                if (isOverOpenThreshold(motionEvent)) {
                    startOpenTray();
                }
                if (this.mTouchFilter != null) {
                    processActionMove(motionEvent);
                }
            }
        }
        return true;
    }

    private void removeLongPressCallback() {
        if (SAFE_DEBUG) {
            Log.i(TAG, "removeLongPressCallback");
        }
        this.mHandler.removeMessages(2);
        this.mHasPerformedLongPress = false;
        if (this.mRequestor.getHanderDragView() != null) {
            this.mRequestor.getHanderDragView().b();
        }
    }

    private void requestSystemKeyEvent(boolean z2) {
        q.f13907b.execute(new i0(z2, 2, this));
    }

    private void resetTouch() {
        this.mTouchFilter = null;
        this.mIsOverThreshold = false;
        this.mLauncherChecker.reset();
    }

    private void sendEdgeOpenedBr() {
        this.mContext.sendBroadcast(new Intent("com.samsung.app.honeyspace.edge.EDGE_OPENED"), "com.samsung.android.app.cocktailbarservice.permission.EDGE_HANDLER_STATE");
    }

    private void setTooltipDirection() {
        SemHoverPopupWindow semHoverPopupWindowSemGetHoverPopup = this.mRequestor.getTriggerLayout().semGetHoverPopup(true);
        if (semHoverPopupWindowSemGetHoverPopup == null) {
            return;
        }
        int dimensionPixelSize = this.mContext.getResources().getDimensionPixelSize(R.dimen.trigger_tooltip_margin);
        if (this.mRequestor.getEdgeArea() == 1) {
            semHoverPopupWindowSemGetHoverPopup.setGravity(787);
            semHoverPopupWindowSemGetHoverPopup.setOffset(-dimensionPixelSize, 0);
        } else {
            semHoverPopupWindowSemGetHoverPopup.setGravity(1301);
            semHoverPopupWindowSemGetHoverPopup.setOffset(dimensionPixelSize, 0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showTriggerView() {
        Log.i(TAG, "showTriggerView");
        this.mRequestor.getTriggerLayout().setVisibility(0);
        this.mRequestor.getTriggerContainer().findViewById(R.id.trigger_layout_container).setVisibility(0);
        if (this.mRequestor.getPrevState() != 2) {
            animTriggerAppear();
        }
        j.f13890c = false;
    }

    private void startOpenTray() {
        acquireCpuBooster();
        removeLongPressCallback();
        this.mRequestor.getWindow().getDecorView().setAlpha(0.0f);
        updateFullScreenWindow();
        this.mRequestor.setCocktailBarWindowType(2);
        notifyPanelVisibilityChanged(1);
        this.mIsOverStartThreshold = true;
        AbstractTouchFilter abstractTouchFilter = this.mTouchFilter;
        if (abstractTouchFilter != null) {
            abstractTouchFilter.setIsOverStartThreshold(true);
        }
        sendEdgeOpenedBr();
        requestSystemKeyEvent(true);
    }

    private void startPerformanceTrace() {
        if (xj.a.f25737x) {
            this.mActionDownDispatched = true;
        }
    }

    private void updateFullScreenWindow() {
        this.mRequestor.putInputRect(null, 0);
        j.f13890c = true;
        this.mRequestor.getTriggerLayout().setVisibility(8);
        this.mRequestor.getTriggerContainer().findViewById(R.id.trigger_layout_container).setVisibility(8);
        this.mRequestor.getPanelContainerController().getPanelContainer().setVisibility(0);
        if (this.mRequestor.setMarginSettingView()) {
            this.mRequestor.getSettingButton().setVisibility(0);
        } else {
            this.mRequestor.getSettingButton().a();
        }
        if (this.mRequestor.getIndexView().getChildCount() > 1) {
            this.mRequestor.getIndexView().setVisibility(0);
        }
        this.mRequestor.getOutTouchView().setVisibility(0);
        this.mRequestor.getDragContainer().setVisibility(0);
        ITrayStateRequestor iTrayStateRequestor = this.mRequestor;
        Context context = this.mContext;
        WindowManager.LayoutParams windowParam = iTrayStateRequestor.getWindowParam();
        hi.a.A(context, windowParam, this.mRequestor.getWindow());
        iTrayStateRequestor.requestUpdateWindowParam(windowParam);
        CocktailBlurManager.getInstance(this.mContext).updateBlurBackground(true);
    }

    private void updateRawTouchRegion(int i6, int i10) {
        Rect rect = this.mTouchRegion;
        int i11 = rect.right - rect.left;
        Rect rect2 = this.mRawTouchRegion;
        rect2.top = i6;
        rect2.bottom = i6 + i10;
        rect2.left = this.mRequestor.getEdgeArea() == 0 ? this.mTouchRegion.left : hi.a.J(this.mContext).widthPixels - i11;
        Rect rect3 = this.mRawTouchRegion;
        rect3.right = rect3.left + i11;
    }

    private void updateTouchRegion() {
        this.mTouchRegion.setEmpty();
        Rect rect = this.mTouchRegion;
        rect.top = 0;
        rect.bottom = getTriggerSizeOfPixel() + 0;
        if ((!xj.a.f25729o && !xj.a.f25731q) || y.j(this.mContext) || hk.a.a(this.mContext).f13844b) {
            if (this.mRequestor.getEdgeArea() == 0) {
                this.mTouchRegion.left = 0;
            } else {
                this.mTouchRegion.left = AbstractTrayState.CONST_WINDOW_SIZE_TRIGGER - AbstractTrayState.CONST_TOUCH_SIZE_TRIGGER;
            }
            Rect rect2 = this.mTouchRegion;
            rect2.right = rect2.left + AbstractTrayState.CONST_TOUCH_SIZE_TRIGGER;
        } else {
            Rect rect3 = this.mTouchRegion;
            rect3.left = 1;
            rect3.right = (AbstractTrayState.CONST_WINDOW_SIZE_TRIGGER + 1) - 1;
        }
        this.mRequestor.putInputRect(this.mTouchRegion, 0);
    }

    private void updateTriggerView() {
        TriggerView triggerLayout = this.mRequestor.getTriggerLayout();
        ViewGroup.LayoutParams layoutParams = triggerLayout.getLayoutParams();
        layoutParams.height = getTriggerSizeOfPixel();
        Context context = this.mContext;
        layoutParams.width = (int) (k9.c.Q(context, k9.c.P(context)) * hk.f.b().f13878c);
        triggerLayout.setLayoutParams(layoutParams);
        triggerLayout.setHandlerColor(t.a(this.mContext));
        triggerLayout.setHandlerAlpha(this.mRequestor.getTriggerTransparency());
        int iP = k9.c.P(this.mContext);
        if (1 == iP) {
            triggerLayout.f8103e.setImageResource(R.drawable.edge_handle_middle_body_mtrl);
            triggerLayout.f8104h.setImageResource(R.drawable.edge_handle_middle_outline_mtrl);
        } else if (2 == iP) {
            triggerLayout.f8103e.setImageResource(R.drawable.edge_handle_thick_body_mtrl);
            triggerLayout.f8104h.setImageResource(R.drawable.edge_handle_thick_outline_mtrl);
        } else {
            triggerLayout.f8103e.setImageResource(R.drawable.edge_handle_thin_body_mtrl);
            triggerLayout.f8104h.setImageResource(R.drawable.edge_handle_thin_outline_mtrl);
        }
        triggerLayout.f8103e.getDrawable().setColorFilter(triggerLayout.f8105i, PorterDuff.Mode.SRC_IN);
    }

    private void updateTriggerVisibility(int i6) {
        android.support.v4.media.e.x("updateTriggerVisibility: delay=", i6, TAG);
        this.mHandler.removeMessages(0);
        this.mHandler.sendEmptyMessageDelayed(0, i6);
    }

    private void updateViewVisibility() {
        this.mRequestor.getPanelContainerController().getPanelContainer().setVisibility(8);
        this.mRequestor.getSettingButton().a();
        this.mRequestor.getIndexView().setVisibility(8);
        this.mRequestor.getOutTouchView().setVisibility(8);
        this.mRequestor.getDragContainer().setVisibility(8);
    }

    public void animTriggerAppear() {
        float width = this.mRequestor.getTriggerLayout().getWidth();
        if (this.mRequestor.getEdgeArea() == 0) {
            width = -width;
        }
        if (width == 0.0f) {
            Context context = this.mContext;
            width = (int) (k9.c.Q(context, k9.c.P(context)) * hk.f.b().f13878c);
            if (this.mRequestor.getEdgeArea() == 0) {
                width = -width;
            }
        }
        AnimationSet animationSet = new AnimationSet(false);
        TranslateAnimation translateAnimation = new TranslateAnimation(width, 0.0f, 0.0f, 0.0f);
        translateAnimation.setDuration(200L);
        animationSet.addAnimation(translateAnimation);
        animationSet.setInterpolator(u.f13915c);
        this.mRequestor.getTriggerLayout().startAnimation(translateAnimation);
    }

    public void collapseTrigger() {
        this.mHandler.removeMessages(1);
        Handler handler = this.mHandler;
        handler.sendMessageDelayed(handler.obtainMessage(1, Boolean.FALSE), 300L);
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTrayState
    public boolean dispatchTouch(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            startPerformanceTrace();
            if (hk.a.a(this.mContext).f13845c) {
                openTrayInAccessibility();
                return true;
            }
        } else {
            endPerformanceTrace();
            if (isTouchInject(motionEvent)) {
                return true;
            }
        }
        if (getAnimationType() == 1 || getAnimationType() == 2) {
            Log.i(TAG, "AnimationType " + getAnimationType());
            return false;
        }
        if (this.mGestureDetector.onTouchEvent(motionEvent) && this.mRequestor.getHanderDragView() == null) {
            this.mIsFlinged = true;
            removeLongPressCallback();
        }
        if (!isOpenByMouse(motionEvent)) {
            return processTouchEvent(motionEvent);
        }
        openTrayInAccessibility();
        removeLongPressCallback();
        return true;
    }

    public int getTriggerSizeOfPixel() {
        return y.n(this.mContext, this.mRequestor.getTriggerSize());
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTrayState
    public int getUiState() {
        return 0;
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTrayState
    public boolean onCloseTray() {
        if (getAnimationType() == 1) {
            j.f13889b = true;
            animCollapseWindow();
        }
        return true;
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTrayState
    public void onEnterState() {
        int i6;
        j.f13889b = true;
        this.mRequestor.getWindow().getDecorView().setVisibility(0);
        TriggerView triggerLayout = this.mRequestor.getTriggerLayout();
        triggerLayout.setOnHoverListener(this);
        triggerLayout.setVisibility(8);
        removeLongPressCallback();
        onUpdateVisible();
        if (j.f13896i) {
            i6 = 500;
        } else {
            WindowManager.LayoutParams windowParam = this.mRequestor.getWindowParam();
            i6 = windowParam.x == 0 && windowParam.y == 0 && windowParam.width == -1 && windowParam.height == -1 ? 250 : 0;
        }
        updateTriggerVisibility(i6);
        this.mRequestor.setCocktailBarWindowType(1);
        notifyPanelVisibilityChanged(2);
        this.mRequestor.setForegroundServiceStart(false);
        setTriggerClickListener();
        hi.a.X0(1, this.mRequestor.getTriggerLayout());
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTrayState
    public void onExitState() {
        this.mHandler.removeMessages(0);
        this.mRequestor.getTriggerLayout().setVisibility(8);
        this.mRequestor.getTriggerContainer().findViewById(R.id.trigger_layout_container).setVisibility(8);
        this.mRequestor.getTriggerContainer().findViewById(R.id.trigger_layout_container).setOnClickListener(null);
        removeLongPressCallback();
        requestSystemKeyEvent(false);
    }

    @Override // android.view.View.OnHoverListener
    public boolean onHover(View view, MotionEvent motionEvent) {
        if (view.getId() != R.id.trigger_layout) {
            return false;
        }
        processHoverEvent(motionEvent);
        return false;
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTrayState
    public void onUpdateVisible() {
        updateTouchRegion();
        int triggerSizeOfPixel = getTriggerSizeOfPixel();
        int iF0 = k9.c.f0(this.mContext, this.mRequestor.getTriggerPosition(), this.mRequestor.getTriggerSize());
        WindowManager.LayoutParams windowParam = this.mRequestor.getWindowParam();
        hi.a.X(windowParam, AbstractTrayState.CONST_WINDOW_SIZE_TRIGGER, triggerSizeOfPixel, iF0, this.mRequestor.getEdgeArea());
        this.mRequestor.requestUpdateWindowParam(windowParam);
        updateRawTouchRegion(iF0, triggerSizeOfPixel);
        updateViewVisibility();
        updateTriggerView();
        ITrayStateRequestor iTrayStateRequestor = this.mRequestor;
        Context context = this.mContext;
        ViewGroup.LayoutParams layoutParams = iTrayStateRequestor.getTriggerLayout().getLayoutParams();
        int edgeArea = this.mRequestor.getEdgeArea();
        Display display = context.getDisplay();
        int rotation = display.getRotation();
        DisplayMetrics displayMetrics = new DisplayMetrics();
        display.getRealMetrics(displayMetrics);
        int i6 = windowParam.y;
        int i10 = layoutParams.height + i6;
        int i11 = 1;
        if (rotation == 2 || rotation == 3) {
            int i12 = displayMetrics.heightPixels;
            int i13 = i12 - i10;
            int i14 = i12 - i6;
            i11 = edgeArea == 0 ? 2 : 1;
            i10 = i14;
            i6 = i13;
        } else if (edgeArea != 0) {
            i11 = 2;
        }
        iTrayStateRequestor.setDeadzoneHoleData(tm.a.B(i6, context, i10, i11));
        setExclusionRect(0, 0, AbstractTrayState.CONST_WINDOW_SIZE_TRIGGER, triggerSizeOfPixel);
        CocktailBlurManager.getInstance(this.mContext).updateBlurAlpha(0.0f);
        CocktailBlurManager.getInstance(this.mContext).updateBlurBackground(false);
    }

    public void requestShowTriggerView() {
        Log.i(TAG, "requestShowTriggerView");
        if (this.mRequestor.getTriggerLayout().getVisibility() != 0) {
            if (!j.f13896i) {
                updateTriggerVisibility(100);
            } else {
                updateTriggerVisibility(500);
                j.f13896i = false;
            }
        }
    }

    public void setTriggerClickListener() {
        if (hk.a.a(this.mContext).f13844b || hk.a.a(this.mContext).f13845c) {
            View viewFindViewById = this.mRequestor.getTriggerContainer().findViewById(R.id.trigger_layout_container);
            viewFindViewById.setOnClickListener(new c(1, this));
            viewFindViewById.setOnKeyListener(new View.OnKeyListener() { // from class: com.samsung.app.honeyspace.edge.controller.traystate.h
                @Override // android.view.View.OnKeyListener
                public final boolean onKey(View view, int i6, KeyEvent keyEvent) {
                    return this.f8008e.lambda$setTriggerClickListener$2(view, i6, keyEvent);
                }
            });
        }
    }
}
