package com.samsung.app.honeyspace.edge.controller.traystate;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Configuration;
import android.graphics.Rect;
import android.os.Binder;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.os.Process;
import android.os.Trace;
import android.text.TextUtils;
import android.util.Log;
import android.util.SparseArray;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import androidx.appcompat.widget.b3;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.cocktailbar.Cocktail;
import com.samsung.android.cocktailbar.SemCocktailBarManager;
import com.samsung.app.honeyspace.edge.CocktailBarForegroundService;
import com.samsung.app.honeyspace.edge.cocktailsettings.EdgePanels;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingUtils;
import com.samsung.app.honeyspace.edge.controller.blur.CocktailBlurManager;
import com.samsung.app.honeyspace.edge.controller.drag.DragContainer;
import com.samsung.app.honeyspace.edge.controller.panelcontainer.PanelContainerController;
import com.samsung.app.honeyspace.edge.ui.view.CocktailBarIndicatorView;
import com.samsung.app.honeyspace.edge.ui.view.CocktailSettingView;
import com.samsung.app.honeyspace.edge.ui.view.TriggerView;
import com.samsung.lib.edge.frameworkreflector.DynamicInputRegionReflector;
import com.sec.android.app.launcher.R;
import f.l;
import hk.j;
import hk.p;
import hk.t;
import hk.u;
import hk.y;
import java.io.PrintWriter;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import y0.g1;
import y0.y0;

/* JADX INFO: loaded from: classes2.dex */
public class TrayStateController {
    private static final int EDGE_POLICY_VISIBLE_DELAY_MS = 500;
    private static final int MSG_EXPAND_WINDOW = 2;
    private static final int MSG_SET_COCKTAILBAR_WINDOW_TYPE = 8;
    private static final int MSG_SET_DEADZONEHOLE = 7;
    private static final int MSG_SET_FOREGROUNDSERVICE_START = 6;
    private static final int MSG_SET_TRAY_STATE = 5;
    private static final int MSG_SYSTEM_UI_VISIBILITY_CHANGED = 11;
    private static final int MSG_UPDATE_COCKTAILBAR_VISIBILITY = 9;
    private static final int MSG_UPDATE_INPUT_RECT = 4;
    private static final int MSG_UPDATE_WINDOW_PARAM = 1;
    private static final int MSG_VISIBLE_BY_EDGE_POLICY = 3;
    private static final int MSG_VISIBLE_BY_IMMERSIVE_MODE = 10;
    private static final int START_ANIMATION_DURATION_MS = 330;
    private static final String TAG = "Edge.TrayStateController";
    public static final int TRAY_STATE_FULL_WINDOW = 1;
    public static final int TRAY_STATE_HIDE = 2;
    public static final int TRAY_STATE_TRIGGER = 0;
    private dl.b mAdapterListener;
    private BgInnerHandler mBgHandler;
    private final Context mContext;
    private ValueAnimator mDescriptionAnim;
    private DragContainer mDragContainer;
    private DynamicInputRegionReflector mDynamicInputRegion;
    private int mEdgeArea;
    private final Handler mHandler;
    private final BroadcastReceiver mHandlerColorReceiver;
    private bl.c mHandlerDragView;
    private CocktailBarIndicatorView mIndexView;
    private InjectorReflection mInjectorReflection;
    private View mOutTouchControlView;
    private PanelContainerController mPanelContainerController;
    private FrameLayout mPanelDescriptionContainer;
    private final ITrayStateRequestor mRequestor;
    private boolean mSecurityPanelEnabled;
    private CocktailSettingView mSettingBtnLayout;
    private boolean mSettingEdgePanelEnabled;
    private float mSettingHandlePosition;
    private float mSettingHandleSize;
    private int mSettingHandleTransparency;
    private int mSettingShowScreen;
    private final hk.d mSettingsManager;
    private TrayVisibilityController mTrayVisibilityController;
    private el.b mTriggerContainer;
    private TriggerView mTriggerLayout;
    private AbstractTrayState mUiState;
    private final TrayVisibilityController.OnTrayVisibilityListener mVisibilityListener;
    private Window mWindow;
    private int mPrevTrayState = 2;
    private final SparseArray<WeakReference<View>> mCachedDescriptionView = new SparseArray<>();

    /* JADX INFO: renamed from: com.samsung.app.honeyspace.edge.controller.traystate.TrayStateController$9, reason: invalid class name */
    public class AnonymousClass9 implements ITrayStateRequestor {
        public AnonymousClass9() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public /* synthetic */ void lambda$initHandlerDragView$0() {
            if (TrayStateController.this.mHandlerDragView == null || TrayStateController.this.mHandlerDragView.getParent() == null) {
                return;
            }
            ((ViewGroup) TrayStateController.this.mHandlerDragView.getParent()).removeView(TrayStateController.this.mHandlerDragView);
            TrayStateController.this.mHandlerDragView = null;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public DragContainer getDragContainer() {
            return TrayStateController.this.mDragContainer;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public int getEdgeArea() {
            return TrayStateController.this.mEdgeArea;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public bl.c getHanderDragView() {
            return TrayStateController.this.mHandlerDragView;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public CocktailBarIndicatorView getIndexView() {
            return TrayStateController.this.mIndexView;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public InjectorReflection getInjector() {
            return TrayStateController.this.mInjectorReflection;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public View getOutTouchView() {
            return TrayStateController.this.mOutTouchControlView;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public PanelContainerController getPanelContainerController() {
            return TrayStateController.this.mPanelContainerController;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public View getPanelDescriptionContainer() {
            return TrayStateController.this.mPanelDescriptionContainer;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public int getPrevState() {
            return TrayStateController.this.mPrevTrayState;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public CocktailSettingView getSettingButton() {
            return TrayStateController.this.mSettingBtnLayout;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public el.b getTriggerContainer() {
            return TrayStateController.this.mTriggerContainer;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public TriggerView getTriggerLayout() {
            return TrayStateController.this.mTriggerLayout;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public float getTriggerPosition() {
            return TrayStateController.this.mSettingHandlePosition;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public float getTriggerSize() {
            return TrayStateController.this.mSettingHandleSize;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public int getTriggerTransparency() {
            return TrayStateController.this.mSettingHandleTransparency;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public Window getWindow() {
            return TrayStateController.this.mWindow;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public WindowManager getWindowManager() {
            return TrayStateController.this.mWindow.getWindowManager();
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public WindowManager.LayoutParams getWindowParam() {
            return TrayStateController.this.mWindow.getAttributes();
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public void initHandlerDragView() {
            if (TrayStateController.this.mHandlerDragView != null) {
                return;
            }
            TrayStateController.this.mHandlerDragView = new bl.c(TrayStateController.this.mContext);
            TrayStateController.this.mHandlerDragView.setVisibility(8);
            TrayStateController.this.mHandlerDragView.setOnHandlerDragViewChanged(new e(this));
            TrayStateController.this.mTriggerContainer.addView(TrayStateController.this.mHandlerDragView, new RelativeLayout.LayoutParams(-1, -1));
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public void putInputRect(Rect rect, int i6) {
            if (TrayStateController.this.mHandler.hasMessages(4)) {
                TrayStateController.this.mHandler.removeMessages(4);
            }
            TrayStateController.this.mHandler.sendMessageDelayed(TrayStateController.this.mHandler.obtainMessage(4, rect), i6);
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public void requestTrayState(int i6) {
            if (TrayStateController.this.mHandler.hasMessages(5)) {
                TrayStateController.this.mHandler.removeMessages(5);
            }
            TrayStateController.this.mHandler.sendMessage(TrayStateController.this.mHandler.obtainMessage(5, Integer.valueOf(i6)));
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public void requestUpdateWindowParam(WindowManager.LayoutParams layoutParams) {
            TrayStateController.this.updateWindowParam(layoutParams);
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public void setCocktailBarWindowType(int i6) {
            if (TrayStateController.this.mBgHandler.hasMessages(8)) {
                TrayStateController.this.mBgHandler.removeMessages(8);
            }
            TrayStateController.this.mBgHandler.sendMessageDelayed(TrayStateController.this.mBgHandler.obtainMessage(8, Integer.valueOf(i6)), 0L);
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public void setDeadzoneHoleData(Bundle bundle) {
            if (TrayStateController.this.mBgHandler.hasMessages(7)) {
                TrayStateController.this.mBgHandler.removeMessages(7);
            }
            TrayStateController.this.mBgHandler.sendMessageDelayed(TrayStateController.this.mBgHandler.obtainMessage(7, bundle), 0L);
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public void setForegroundServiceStart(boolean z2) {
            if (TrayStateController.this.mBgHandler.hasMessages(6)) {
                TrayStateController.this.mBgHandler.removeMessages(6);
            }
            TrayStateController.this.mBgHandler.sendMessageDelayed(TrayStateController.this.mBgHandler.obtainMessage(6, Boolean.valueOf(z2)), 0L);
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public boolean setMarginSettingView() {
            cl.d dVarH = wk.a.e(TrayStateController.this.mContext).h();
            if (dVarH == null) {
                TrayStateController.this.mSettingBtnLayout.setDefaultMargin(TrayStateController.this.mEdgeArea);
                return false;
            }
            if (TrayStateController.this.mSecurityPanelEnabled && dVarH.f4651n) {
                TrayStateController.this.mSettingBtnLayout.setDefaultMargin(TrayStateController.this.mEdgeArea);
                return true;
            }
            TrayStateController.this.mSettingBtnLayout.c(TrayStateController.this.mEdgeArea, dVarH);
            return true;
        }

        @Override // com.samsung.app.honeyspace.edge.controller.traystate.ITrayStateRequestor
        public void updateDescription() {
            TrayStateController trayStateController = TrayStateController.this;
            trayStateController.updateDescriptionLayout(wk.a.e(trayStateController.mContext).h());
        }
    }

    public static class BgInnerHandler extends Handler {
        private final WeakReference<TrayStateController> mController;

        public BgInnerHandler(Looper looper, TrayStateController trayStateController) {
            super(looper);
            this.mController = new WeakReference<>(trayStateController);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            TrayStateController trayStateController = this.mController.get();
            if (trayStateController == null) {
            }
            super.handleMessage(message);
            switch (message.what) {
                case 6:
                    trayStateController.setForegroundServiceStart(((Boolean) message.obj).booleanValue());
                    break;
                case 7:
                    trayStateController.setDeadzoneHole((Bundle) message.obj);
                    break;
                case 8:
                    trayStateController.setCocktailBarWindowType(((Integer) message.obj).intValue());
                    break;
                case 9:
                    trayStateController.updateCocktailBarVisibility(((Integer) message.obj).intValue());
                    break;
                case 11:
                    trayStateController.processSystemUiVisibilityChanged(((Integer) message.obj).intValue());
                    break;
            }
        }
    }

    public static class InnerHandler extends Handler {
        private final WeakReference<TrayStateController> mController;

        public InnerHandler(TrayStateController trayStateController) {
            this.mController = new WeakReference<>(trayStateController);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            TrayStateController trayStateController = this.mController.get();
            if (trayStateController == null) {
                return;
            }
            try {
                Trace.beginSection("TrayState handleMessage " + message.what);
                super.handleMessage(message);
                int i6 = message.what;
                if (i6 == 1) {
                    trayStateController.handleUpdateWindowParam((WindowManager.LayoutParams) message.obj);
                } else if (i6 == 2) {
                    trayStateController.mUiState.animExtendWindow();
                } else if (i6 == 3) {
                    trayStateController._setVisibleByEdgePolicy(((Boolean) message.obj).booleanValue());
                } else if (i6 == 4) {
                    trayStateController.putInputRect((Rect) message.obj);
                } else if (i6 == 5) {
                    trayStateController.setUiState(((Integer) message.obj).intValue());
                } else if (i6 == 10) {
                    trayStateController.setImmersiveMode(((Boolean) message.obj).booleanValue());
                }
            } finally {
                Trace.endSection();
            }
        }
    }

    public TrayStateController(Context context) {
        TrayVisibilityController.OnTrayVisibilityListener onTrayVisibilityListener = new TrayVisibilityController.OnTrayVisibilityListener() { // from class: com.samsung.app.honeyspace.edge.controller.traystate.TrayStateController.7
            private void setTrayState(int i6) {
                if (Process.myPid() != Binder.getCallingPid()) {
                    TrayStateController.this.mRequestor.requestTrayState(i6);
                    return;
                }
                if (TrayStateController.this.mHandler.hasMessages(5)) {
                    TrayStateController.this.mHandler.removeMessages(5);
                }
                TrayStateController.this.setUiState(i6);
            }

            @Override // com.samsung.app.honeyspace.edge.controller.traystate.TrayVisibilityController.OnTrayVisibilityListener
            public void applySecurityPanel(boolean z2) {
                TrayStateController.this.mSecurityPanelEnabled = z2;
                TrayStateController.this.applySecurityPanelView();
                TrayStateController.this.applySecurityPanelDescriptionView();
                uh.a.f24093l = z2;
            }

            @Override // com.samsung.app.honeyspace.edge.controller.traystate.TrayVisibilityController.OnTrayVisibilityListener
            public void onKeyguardGone() {
            }

            @Override // com.samsung.app.honeyspace.edge.controller.traystate.TrayVisibilityController.OnTrayVisibilityListener
            public void onNotifyUpdateTray() {
                if (TrayStateController.this.mTrayVisibilityController == null) {
                    return;
                }
                if (TrayStateController.this.mUiState != null) {
                    TrayStateController.this.mUiState.resetAnim();
                }
                if (!TrayStateController.this.mTrayVisibilityController.isTrayVisible()) {
                    setTrayState(2);
                    return;
                }
                int currentUiState = TrayStateController.this.getCurrentUiState();
                android.support.v4.media.e.x("onNotifyUpdateTray: state=", currentUiState, TrayStateController.TAG);
                if (currentUiState != 2) {
                    return;
                }
                setTrayState(0);
            }

            @Override // com.samsung.app.honeyspace.edge.controller.traystate.TrayVisibilityController.OnTrayVisibilityListener
            public void onTrayVisible() {
                if (TrayStateController.this.mUiState instanceof TrayStateFullWindow) {
                    TrayStateController.this.mUiState.animCollapseWindow();
                }
            }
        };
        this.mVisibilityListener = onTrayVisibilityListener;
        this.mHandlerColorReceiver = new BroadcastReceiver() { // from class: com.samsung.app.honeyspace.edge.controller.traystate.TrayStateController.8
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context2, Intent intent) {
                if ("edge_handler_color".equals(intent.getAction())) {
                    int intExtra = intent.getIntExtra("extra_edge_handler_color", 0);
                    if (TrayStateController.this.mTriggerLayout != null) {
                        TrayStateController.this.mTriggerLayout.setHandlerColor(intExtra);
                    }
                }
            }
        };
        this.mRequestor = new AnonymousClass9();
        this.mContext = context;
        this.mHandler = new InnerHandler(this);
        createBgHandler();
        this.mSettingsManager = hk.d.a();
        this.mTrayVisibilityController = new TrayVisibilityController(context, onTrayVisibilityListener);
        initSettingValue();
        if (xj.a.f25719e) {
            registerHandlerColorReceiver();
        }
        hi.a.D(context).updateCocktailBarPosition(this.mEdgeArea == 0 ? 1 : 2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void _setVisibleByEdgePolicy(boolean z2) {
        TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
        if (trayVisibilityController != null) {
            trayVisibilityController.setVisibleByEdgePolicy(z2);
            this.mTrayVisibilityController.updateTrayVisible();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applySecurityPanelDescriptionView() {
        int childCount = this.mPanelDescriptionContainer.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            el.d dVar = (el.d) this.mPanelDescriptionContainer.getChildAt(i6);
            if (this.mSecurityPanelEnabled && dVar.f9896q.f4651n) {
                dVar.f9891l.setVisibility(8);
            } else {
                dVar.f9891l.setVisibility(0);
            }
        }
    }

    private void clearCachedDescriptionView() {
        this.mCachedDescriptionView.clear();
    }

    private void createBgHandler() {
        HandlerThread handlerThread = new HandlerThread("TrayStateController_BG", 10);
        handlerThread.start();
        if (this.mBgHandler == null) {
            this.mBgHandler = new BgInnerHandler(handlerThread.getLooper(), this);
        }
    }

    private void expandWindow() {
        TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
        if (trayVisibilityController != null) {
            trayVisibilityController.removeUpdateMessage();
        }
        if (this.mHandler.hasMessages(2)) {
            this.mHandler.removeMessages(2);
        }
        this.mHandler.sendEmptyMessage(2);
    }

    private void forceExpandTray() {
        Object objInvokeNormalMethod;
        this.mUiState.onExitState();
        j.f13890c = true;
        this.mRequestor.putInputRect(null, 0);
        this.mRequestor.getWindow().getDecorView().setAlpha(0.0f);
        this.mRequestor.getTriggerLayout().setVisibility(8);
        this.mRequestor.getTriggerContainer().findViewById(R.id.trigger_layout_container).setVisibility(8);
        this.mRequestor.getPanelContainerController().getPanelContainer().setVisibility(0);
        this.mRequestor.setMarginSettingView();
        this.mRequestor.getSettingButton().setVisibility(0);
        if (this.mRequestor.getIndexView().getChildCount() > 1) {
            this.mRequestor.getIndexView().setVisibility(0);
        }
        this.mRequestor.getOutTouchView().setVisibility(0);
        this.mRequestor.getDragContainer().setVisibility(0);
        if (uh.a.f24090i == null) {
            uh.a.f24090i = new bk.a(13);
        }
        bk.a aVar = uh.a.f24090i;
        Context context = this.mContext;
        aVar.getClass();
        SemCocktailBarManager semCocktailBarManagerE = hi.a.E(context);
        hi.a.f13678d = (((semCocktailBarManagerE != null && (objInvokeNormalMethod = aVar.invokeNormalMethod(semCocktailBarManagerE, "getSystemBarAppearance")) != null) ? ((Integer) objInvokeNormalMethod).intValue() : 0) & 16) != 0;
        Context context2 = this.mContext;
        WindowManager.LayoutParams attributes = this.mWindow.getAttributes();
        hi.a.A(context2, attributes, this.mWindow);
        updateWindowParam(attributes);
        if (this.mHandler.hasMessages(3)) {
            Log.i(TAG, "Remove messages about changed edge visible");
            this.mHandler.removeMessages(3);
            TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
            if (trayVisibilityController != null) {
                trayVisibilityController.setVisibleByEdgePolicy(true);
            }
        }
        expandWindow();
    }

    private View getCachedDescriptionView(Cocktail cocktail) {
        int cocktailId = cocktail.getCocktailId();
        if (cocktail.isPackageUpdated()) {
            Log.i(TAG, "getCachedDescriptionView : packaged was updated(" + cocktail.getCocktailId() + ").");
            return null;
        }
        WeakReference<View> weakReference = this.mCachedDescriptionView.get(cocktailId);
        if (weakReference == null) {
            Log.i(TAG, "getCachedDescriptionView : descriptionViewRef is null(" + cocktail.getCocktailId() + ").");
            return null;
        }
        View view = weakReference.get();
        if (view != null) {
            return view;
        }
        Log.i(TAG, "getCachedDescriptionView : descriptionView is null(" + cocktail.getCocktailId() + ").");
        return null;
    }

    private el.d getMatchedDescriptionView(cl.d dVar) {
        for (int i6 = 0; i6 < this.mPanelDescriptionContainer.getChildCount(); i6++) {
            el.d dVar2 = (el.d) this.mPanelDescriptionContainer.getChildAt(i6);
            cl.d dVar3 = dVar2.f9896q;
            if (dVar3 != null && dVar3.equals(dVar)) {
                return dVar2;
            }
        }
        return null;
    }

    private View getNextDescriptionView(cl.d dVar) {
        View view;
        View cachedDescriptionView = getCachedDescriptionView(dVar.getCocktail());
        if (cachedDescriptionView != null) {
            ((el.d) cachedDescriptionView).i(dVar);
            view = cachedDescriptionView;
        } else {
            el.d dVar2 = new el.d(this.mPanelDescriptionContainer.getContext(), dVar, this.mEdgeArea);
            boolean zE = dVar2.e();
            view = dVar2;
            if (zE) {
                putCachedDescriptionView(dVar.getCocktail().getCocktailId(), dVar2);
                view = dVar2;
            }
        }
        return view;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handleUpdateWindowParam(WindowManager.LayoutParams layoutParams) {
        this.mWindow.setAttributes(layoutParams);
        WindowManager windowManager = this.mWindow.getWindowManager();
        if (windowManager == null) {
            Log.i(TAG, "handleUpdateWindowParam: WindowManager is null " + layoutParams);
            return;
        }
        View decorView = this.mWindow.getDecorView();
        if (decorView == null || !decorView.isAttachedToWindow()) {
            Log.i(TAG, "handleUpdateWindowParam: decorview is not attached yet");
        } else {
            windowManager.updateViewLayout(this.mWindow.getDecorView(), layoutParams);
        }
        this.mWindow.getDecorView().requestLayout();
        this.mWindow.getDecorView().setAlpha(1.0f);
        j.f13891d = layoutParams.width == -1;
    }

    private void initDescriptionContainer() {
        dl.c cVar = wk.a.e(this.mPanelDescriptionContainer.getContext()).f25093d;
        if (cVar != null) {
            dl.b bVar = this.mAdapterListener;
            ArrayList arrayList = cVar.f9095j;
            arrayList.remove(bVar);
            dl.b bVar2 = this.mAdapterListener;
            if (bVar2 != null) {
                arrayList.add(bVar2);
            }
        }
    }

    private void initDragView() {
        this.mDragContainer = new DragContainer(this.mContext, this.mTriggerContainer.findViewById(R.id.drag_bg));
    }

    private void initIndexView() {
        this.mIndexView = (CocktailBarIndicatorView) this.mTriggerContainer.findViewById(R.id.edge_panel_index_view);
    }

    private void initOutTouchControlView(el.b bVar) {
        View viewFindViewById = bVar.findViewById(R.id.out_touch_region_view);
        this.mOutTouchControlView = viewFindViewById;
        viewFindViewById.setOnTouchListener(new View.OnTouchListener() { // from class: com.samsung.app.honeyspace.edge.controller.traystate.d
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return this.f8003e.lambda$initOutTouchControlView$1(view, motionEvent);
            }
        });
    }

    private void initSettingBtn() {
        CocktailSettingView cocktailSettingView = (CocktailSettingView) this.mTriggerContainer.findViewById(R.id.global_edge_setting_layout);
        this.mSettingBtnLayout = cocktailSettingView;
        hi.a.X0(1, cocktailSettingView);
        this.mSettingBtnLayout.setOnClickListener(new c(0, this));
    }

    private void initSettingValue() {
        this.mEdgeArea = k9.c.F(this.mContext);
        this.mSettingHandleSize = k9.c.M(this.mContext);
        this.mSettingHandlePosition = k9.c.L(this.mContext);
        this.mSettingHandleTransparency = k9.c.O(this.mContext);
        this.mSettingShowScreen = k9.c.G(this.mContext);
        hk.c cVar = new hk.c(this.mHandler) { // from class: com.samsung.app.honeyspace.edge.controller.traystate.TrayStateController.2
            @Override // hk.c
            public void onChange() {
                float fL = k9.c.L(TrayStateController.this.mContext);
                Log.i(TrayStateController.TAG, "handlePositionObserver: " + fL);
                if (TrayStateController.this.mSettingHandlePosition == fL) {
                    return;
                }
                TrayStateController.this.mSettingHandlePosition = fL;
                if (TrayStateController.this.mUiState instanceof TrayStateTrigger) {
                    TrayStateController.this.mUiState.onUpdateVisible();
                }
            }
        };
        hk.c cVar2 = new hk.c(this.mHandler) { // from class: com.samsung.app.honeyspace.edge.controller.traystate.TrayStateController.3
            @Override // hk.c
            public void onChange() {
                float fM = k9.c.M(TrayStateController.this.mContext);
                Log.i(TrayStateController.TAG, "sizeObserver: " + fM);
                if (TrayStateController.this.mSettingHandleSize == fM) {
                    return;
                }
                hi.a.i1(TrayStateController.this.mContext);
                TrayStateController.this.mSettingHandleSize = fM;
                if (TrayStateController.this.mUiState instanceof TrayStateTrigger) {
                    TrayStateController.this.mUiState.onUpdateVisible();
                }
            }
        };
        hk.c cVar3 = new hk.c(this.mHandler) { // from class: com.samsung.app.honeyspace.edge.controller.traystate.TrayStateController.4
            @Override // hk.c
            public void onChange() {
                int iO = k9.c.O(TrayStateController.this.mContext);
                android.support.v4.media.e.x("transparencyObserver: ", iO, TrayStateController.TAG);
                if (TrayStateController.this.mSettingHandleTransparency == iO) {
                    return;
                }
                TrayStateController.this.mSettingHandleTransparency = iO;
                if (TrayStateController.this.mUiState instanceof TrayStateTrigger) {
                    TrayStateController.this.mUiState.onUpdateVisible();
                }
            }
        };
        hk.c cVar4 = new hk.c(this.mHandler) { // from class: com.samsung.app.honeyspace.edge.controller.traystate.TrayStateController.5
            @Override // hk.c
            public void onChange() {
                int iG = k9.c.G(TrayStateController.this.mContext);
                android.support.v4.media.e.x("showScreenObserver: ", iG, TrayStateController.TAG);
                if (TrayStateController.this.mSettingShowScreen == iG) {
                    return;
                }
                TrayStateController.this.mSettingShowScreen = iG;
                if (y.j(TrayStateController.this.mContext)) {
                    TrayStateController trayStateController = TrayStateController.this;
                    trayStateController.setVisibleByShowScreen(k9.c.G(trayStateController.mContext) != 1);
                } else {
                    TrayStateController trayStateController2 = TrayStateController.this;
                    trayStateController2.setVisibleByShowScreen(k9.c.G(trayStateController2.mContext) != 2);
                }
            }
        };
        this.mSettingsManager.d(this.mContext.getContentResolver(), 2, "edge_handler_position_percent", Float.class, Float.valueOf(k9.c.J(this.mContext)), cVar);
        this.mSettingsManager.d(this.mContext.getContentResolver(), 3, "edge_handle_size_percent", Float.class, Float.valueOf(k9.c.I(this.mContext)), cVar2);
        this.mSettingsManager.d(this.mContext.getContentResolver(), 3, "edge_handle_transparency", Integer.class, 70, cVar3);
        this.mSettingsManager.d(this.mContext.getContentResolver(), 2, "edge_show_screen", Integer.class, 0, cVar4);
        j.f13888a = this.mEdgeArea;
        Log.i(TAG, "initSettingValue : area : " + this.mEdgeArea + " , size: " + this.mSettingHandleSize + " , pos: " + this.mSettingHandlePosition + " trans: " + this.mSettingHandleTransparency + " showScreen: " + this.mSettingShowScreen);
        hi.a.i1(this.mContext);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean lambda$initOutTouchControlView$1(View view, MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action != 0 && action != 5) {
            return false;
        }
        this.mUiState.actOutTouch();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void lambda$initSettingBtn$0(View view) {
        Context context = this.mContext;
        Intent intent = new Intent("com.samsung.app.honeyspace.edge.settings.SETTINGSMAIN");
        intent.setClass(context, EdgePanels.class);
        intent.addFlags(268435456);
        intent.addFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
        intent.putExtra("FromPanel", true);
        hi.a.u0(PendingIntent.getActivity(context, 0, intent, 201326592), context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void lambda$setDescriptionAnim$2(View view, View view2, ValueAnimator valueAnimator) {
        float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        if (view != null) {
            view.setAlpha(1.0f - fFloatValue);
        }
        view2.setAlpha(fFloatValue);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void processSystemUiVisibilityChanged(int i6) {
        StringBuilder sbF = b3.f("systemUiVisibilityChanged : ", i6, " ");
        sbF.append(getCurrentUiState());
        Log.i(TAG, sbF.toString());
        if ((i6 & 1) == 0 || (i6 & 2) == 0) {
            hi.a.f13677c = false;
            setVisibleByImmersiveMode(false, 0);
            return;
        }
        if ((i6 & 4) != 0) {
            hi.a.f13677c = true;
            setVisibleByImmersiveMode(false, 0);
            return;
        }
        hi.a.f13677c = false;
        TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
        if ((trayVisibilityController == null || !trayVisibilityController.isKeyguardShowing()) && !j.f13890c) {
            if (!(this.mUiState instanceof TrayStateFullWindow)) {
                setVisibleByImmersiveMode(true, 0);
            } else if (j.f13889b) {
                setVisibleByImmersiveMode(true, 300);
            }
        }
    }

    private void putCachedDescriptionView(int i6, View view) {
        this.mCachedDescriptionView.put(i6, new WeakReference<>(view));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void putInputRect(Rect rect) {
        if (this.mDynamicInputRegion == null) {
            this.mDynamicInputRegion = new DynamicInputRegionReflector();
        }
        this.mDynamicInputRegion.putRect(this.mWindow, rect);
        Log.i(TAG, "putInputRect mDynamicInputRegion=" + this.mDynamicInputRegion);
    }

    private void registerHandlerColorReceiver() {
        this.mContext.registerReceiver(this.mHandlerColorReceiver, new IntentFilter("edge_handler_color"), 2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setCocktailBarWindowType(int i6) {
        try {
            hi.a.D(this.mContext).updateCocktailBarWindowType(i6);
        } catch (NoSuchMethodError e3) {
            e3.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setDeadzoneHole(Bundle bundle) {
        tm.a.p0(bundle, this.mContext);
    }

    private void setDescriptionAnim(final View view, View view2) {
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.mDescriptionAnim = valueAnimatorOfFloat;
        valueAnimatorOfFloat.addUpdateListener(new g1(view, view2));
        this.mDescriptionAnim.addListener(new AnimatorListenerAdapter() { // from class: com.samsung.app.honeyspace.edge.controller.traystate.TrayStateController.6
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                super.onAnimationEnd(animator);
                TrayStateController.this.mPanelDescriptionContainer.removeView(view);
            }
        });
        this.mDescriptionAnim.setDuration(330L);
        this.mDescriptionAnim.setInterpolator(u.f13914b);
        this.mDescriptionAnim.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setForegroundServiceStart(boolean z2) {
        Intent intent = new Intent(this.mContext, (Class<?>) CocktailBarForegroundService.class);
        if (z2) {
            this.mContext.startService(intent);
        } else {
            this.mContext.stopService(intent);
        }
    }

    private void setVisibleByImmersiveMode(boolean z2, int i6) {
        this.mHandler.removeMessages(10);
        Handler handler = this.mHandler;
        handler.sendMessageDelayed(handler.obtainMessage(10, Boolean.valueOf(z2)), i6);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setVisibleByShowScreen(boolean z2) {
        TrayVisibilityController trayVisibilityController;
        if (!xj.a.f25729o || xj.a.f25725k || (trayVisibilityController = this.mTrayVisibilityController) == null) {
            return;
        }
        trayVisibilityController.setVisibleByShowScreen(z2);
        this.mTrayVisibilityController.updateTrayVisible();
    }

    private void unRegisterHandlerColorReceiver() {
        this.mContext.unregisterReceiver(this.mHandlerColorReceiver);
    }

    private void updateActiveEdgeArea() {
        WindowManager.LayoutParams attributes = this.mWindow.getAttributes();
        int i6 = this.mEdgeArea;
        if (i6 == 0) {
            attributes.gravity = 51;
        } else if (i6 == 1) {
            attributes.gravity = 53;
        }
        updateWindowParam(attributes);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateCocktailBarVisibility(int i6) {
        if (i6 == 2) {
            hi.a.D(this.mContext).updateCocktailBarVisibility(2);
        } else {
            hi.a.D(this.mContext).updateCocktailBarVisibility(1);
        }
    }

    private void updateCocktailbarVisibility(int i6) {
        if (this.mBgHandler.hasMessages(9)) {
            this.mBgHandler.removeMessages(9);
        }
        BgInnerHandler bgInnerHandler = this.mBgHandler;
        bgInnerHandler.sendMessageDelayed(bgInnerHandler.obtainMessage(9, Integer.valueOf(i6)), 0L);
    }

    private void updateDescriptionLayout() {
        int childCount = this.mPanelDescriptionContainer.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            el.d dVar = (el.d) this.mPanelDescriptionContainer.getChildAt(i6);
            int i10 = this.mEdgeArea;
            dVar.removeAllViews();
            dVar.f9900u = -1;
            dVar.f9894o = null;
            dVar.f9898s = i10;
            dVar.d(i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateIndexView(int i6, cl.d dVar) {
        CocktailBarIndicatorView cocktailBarIndicatorView = this.mIndexView;
        if (cocktailBarIndicatorView == null || dVar == null) {
            return;
        }
        cocktailBarIndicatorView.f8090e.removeMessages(0);
        l lVar = cocktailBarIndicatorView.f8090e;
        lVar.sendMessage(lVar.obtainMessage(0, Integer.valueOf(i6)));
        this.mIndexView.c(i6, getCurrentUiState(), dVar.getLabel());
    }

    private void viewDataChangedForDescriptionView(cl.d dVar, int i6) {
        int cocktailId = dVar.getCocktail().getCocktailId();
        WeakReference<View> weakReference = this.mCachedDescriptionView.get(cocktailId);
        View matchedDescriptionView = weakReference != null ? weakReference.get() : null;
        if (matchedDescriptionView == null) {
            matchedDescriptionView = getMatchedDescriptionView(dVar);
        }
        if (matchedDescriptionView == null) {
            return;
        }
        if (wk.a.f(this.mContext).b() == cocktailId) {
            ((el.d) matchedDescriptionView).k(i6);
        } else {
            ((el.d) matchedDescriptionView).setDirtyDataChanged(i6);
        }
    }

    public void applySecurityPanelView() {
        TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
        if (trayVisibilityController != null) {
            trayVisibilityController.applySecurityPanelView(this.mSecurityPanelEnabled);
        }
    }

    public boolean collapseTray() {
        return this.mUiState.onCloseTray();
    }

    public boolean dispatchTouch(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            this.mInjectorReflection = new InjectorReflection(this.mContext, this.mRequestor.getWindow().getDecorView().getWindowToken());
        }
        AbstractTrayState abstractTrayState = this.mUiState;
        return abstractTrayState != null && abstractTrayState.dispatchTouch(motionEvent);
    }

    public void dump(PrintWriter printWriter) {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(this.mContext.getSharedPreferences("dump_shared_pref", 0).getString("tray_state", ""));
        sb2.append(this.mContext.getSharedPreferences("dump_shared_pref", 0).getString("handler_move", ""));
        sb2.append(this.mContext.getSharedPreferences("dump_shared_pref", 0).getString("handler_size", ""));
        sb2.append(this.mContext.getSharedPreferences("dump_shared_pref", 0).getString("handler_transparency", ""));
        sb2.append(this.mContext.getSharedPreferences("dump_shared_pref", 0).getString("default_panel_load", ""));
        printWriter.println(sb2);
    }

    public void expandTray() {
        TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
        if (trayVisibilityController == null || trayVisibilityController.isTrayVisible()) {
            if (this.mUiState instanceof TrayStateFullWindow) {
                return;
            }
            forceExpandTray();
        } else {
            Log.i(TAG, "expandTray: non expandable policy " + this.mTrayVisibilityController.getState());
        }
    }

    public int getCurrentUiState() {
        AbstractTrayState abstractTrayState = this.mUiState;
        if (abstractTrayState != null) {
            return abstractTrayState.getUiState();
        }
        return 2;
    }

    public int getEdgeArea() {
        return this.mEdgeArea;
    }

    public boolean isKeyguardShowingState() {
        TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
        if (trayVisibilityController != null) {
            return trayVisibilityController.isKeyguardShowingState();
        }
        Log.i(TAG, "isKeyguardShowingState() mTrayVisibilityController is null..");
        return false;
    }

    public boolean isSecurityPanelEnabled() {
        return this.mSecurityPanelEnabled;
    }

    public boolean isTrayVisibleState() {
        TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
        if (trayVisibilityController != null && trayVisibilityController.isTrayVisible()) {
            return true;
        }
        StringBuilder sb2 = new StringBuilder("isTrayVisibleState: non expandable policy ");
        TrayVisibilityController trayVisibilityController2 = this.mTrayVisibilityController;
        sb2.append(trayVisibilityController2 != null ? Integer.valueOf(trayVisibilityController2.getState()) : "null");
        Log.i(TAG, sb2.toString());
        return false;
    }

    public void onConfigurationChanged(Configuration configuration) {
        boolean z2;
        try {
            Trace.beginSection("TrayState onConfigurationChanged");
            boolean z3 = true;
            boolean z9 = hk.e.a().f13864a != configuration.orientation;
            boolean z10 = hk.e.a().f13865b != configuration.densityDpi;
            if (hk.e.a().f13866c == configuration.smallestScreenWidthDp) {
                z3 = false;
            }
            TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
            if (trayVisibilityController != null) {
                if (z10 || z3) {
                    trayVisibilityController.onConfigurationChanged(configuration);
                    this.mTrayVisibilityController.updateTrayVisible();
                    CocktailBlurManager.getInstance(this.mContext).onConfigurationChanged();
                } else if (z9) {
                    trayVisibilityController.onOrientationChanged(configuration);
                    this.mTrayVisibilityController.updateRotationTrayVisible();
                    if (k9.a.f16197m == null) {
                        k9.a.u0("getCompassCalibratingState");
                        z2 = false;
                    } else {
                        z2 = k9.a.f16198n;
                    }
                    if (!z2) {
                        setUiState(0);
                    }
                }
            }
            if (!configuration.getLocales().get(0).equals(hk.e.a().f13872i)) {
                y0.k(this.mWindow.getDecorView(), this.mContext.getString(R.string.edge_window_title));
                this.mTriggerLayout.setContentDescription(this.mContext.getResources().getString(R.string.edge_panels_tool_tip));
                el.b bVar = this.mTriggerContainer;
                if (bVar != null) {
                    bVar.d();
                }
                clearCachedDescriptionView();
            }
            if (z9) {
                el.b bVar2 = this.mTriggerContainer;
                if (bVar2 != null && xj.a.f25724j) {
                    Rect rect = p.f13903a;
                    Rect rect2 = bVar2.f9884x;
                    if (!rect2.equals(rect)) {
                        rect2.set(rect);
                        bVar2.i();
                    }
                    this.mTriggerContainer.f(configuration.orientation, false);
                }
            } else {
                AbstractTrayState abstractTrayState = this.mUiState;
                if (abstractTrayState instanceof TrayStateTrigger) {
                    abstractTrayState.onEnterState();
                }
                updateDescriptionLayout();
                if ((!xj.a.f25723i || y.k(configuration)) && configuration.orientation == 2) {
                    setUiState(2);
                } else {
                    unhideTray();
                }
            }
        } finally {
            Trace.endSection();
        }
    }

    public void onCreate() {
        if (this.mTrayVisibilityController == null) {
            this.mTrayVisibilityController = new TrayVisibilityController(this.mContext, this.mVisibilityListener);
        }
        if (this.mAdapterListener == null) {
            this.mAdapterListener = new dl.b() { // from class: com.samsung.app.honeyspace.edge.controller.traystate.TrayStateController.1
                @Override // dl.b
                public void onStartPanelRevolving() {
                    TrayStateController.this.mIndexView.d();
                }

                @Override // dl.b
                public void onViewChanged(int i6, cl.d dVar) {
                    TrayStateController.this.updateIndexView(i6, dVar);
                    TrayStateController.this.updateDescriptionLayout(dVar);
                    TrayStateController.this.mDragContainer.updateVisibility(dVar);
                }
            };
        }
    }

    public void onDestroy() {
        TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
        if (trayVisibilityController != null) {
            trayVisibilityController.onDestroy();
            this.mTrayVisibilityController = null;
        }
        if (this.mAdapterListener != null) {
            dl.c cVar = wk.a.e(this.mPanelDescriptionContainer.getContext()).f25093d;
            if (cVar != null) {
                cVar.f9095j.remove(this.mAdapterListener);
            }
            this.mAdapterListener = null;
        }
        hk.d dVar = this.mSettingsManager;
        dVar.f13860a.clear();
        dVar.f13861b.clear();
        dVar.f13862c.clear();
        this.mHandler.removeCallbacksAndMessages(null);
        this.mBgHandler.removeCallbacksAndMessages(null);
        this.mBgHandler.getLooper().quit();
        if (xj.a.f25719e) {
            unRegisterHandlerColorReceiver();
        }
        this.mInjectorReflection = null;
        CocktailBlurManager.getInstance(this.mContext).onDestroy();
    }

    public void onFoldStateChanged(boolean z2) {
        if (z2) {
            setVisibleByShowScreen(k9.c.G(this.mContext) != 1);
        } else {
            setVisibleByShowScreen(k9.c.G(this.mContext) != 2);
        }
    }

    public void onNoteComponent(ComponentName componentName) {
        if (this.mTrayVisibilityController == null || hi.a.h0(this.mContext, componentName)) {
            return;
        }
        this.mTrayVisibilityController.onNoteComponent();
    }

    public void removeAllPanelDescriptionView() {
        int childCount = this.mPanelDescriptionContainer.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = this.mPanelDescriptionContainer.getChildAt(i6);
            if (childAt instanceof el.d) {
                ((el.d) childAt).w = null;
            }
        }
        this.mPanelDescriptionContainer.removeAllViews();
    }

    public void removeCachedDescriptionView(int i6) {
        this.mCachedDescriptionView.remove(i6);
    }

    public void requestTrayVisibility() {
        TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
        if (trayVisibilityController != null) {
            trayVisibilityController.updateTrayVisible();
        }
    }

    public void requestUpdateDescriptionLayout(Cocktail cocktail) {
        wk.j jVarF = wk.a.f(this.mContext);
        if (jVarF.b() == cocktail.getCocktailId()) {
            updateDescriptionLayout(jVarF.c());
        }
    }

    public void requestUpdateVisible() {
        this.mUiState.onUpdateVisible();
        this.mTriggerContainer.c(this.mEdgeArea);
        updateDescriptionLayout();
        this.mDragContainer.updateVisibleArea(0);
    }

    public void resetAnimation() {
        this.mUiState.resetAnim();
    }

    public void screenTurnedOn(boolean z2) {
        TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
        if (trayVisibilityController != null) {
            trayVisibilityController.screenTurnedOn(z2);
        }
    }

    public void setAlphaSettingView(float f10) {
        this.mSettingBtnLayout.setAlpha(f10);
    }

    public void setCollapseWindow() {
        if (this.mUiState.getUiState() == 1) {
            setUiState(0);
        }
    }

    public void setContainer(el.b bVar, PanelContainerController panelContainerController, TriggerView triggerView, FrameLayout frameLayout) {
        ComponentName componentNameK;
        el.b bVar2 = this.mTriggerContainer;
        if (bVar2 == null || bVar2 != bVar) {
            this.mTriggerContainer = bVar;
            initSettingBtn();
            initIndexView();
            initDragView();
            clearCachedDescriptionView();
            initOutTouchControlView(bVar);
        }
        this.mPanelContainerController = panelContainerController;
        this.mTriggerLayout = triggerView;
        this.mPanelDescriptionContainer = frameLayout;
        initDescriptionContainer();
        if (xj.a.f25719e) {
            this.mTriggerLayout.setHandlerColor(t.a(this.mContext));
        }
        AbstractTrayState abstractTrayState = this.mUiState;
        if (abstractTrayState == null) {
            TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
            if (trayVisibilityController != null) {
                setUiState(trayVisibilityController.isTrayVisible() ? 0 : 2);
            }
        } else {
            abstractTrayState.onUpdateVisible();
        }
        if (j.f13897j && (componentNameK = hi.a.K(this.mContext, 1)) != null && TextUtils.equals("com.samsung.android.retail.screensaver", componentNameK.getPackageName())) {
            Log.i(TAG, "isRetailScreenSaver");
            setVisibleByEdgePolicy(false);
        }
        CocktailBlurManager.getInstance(this.mContext).setFullBlurDimView(this.mTriggerContainer.findViewById(R.id.blur_screenshot), this.mTriggerContainer.findViewById(R.id.capture_dim));
        CocktailBlurManager.getInstance(this.mContext).removeFullBlurBg();
    }

    public void setCoverState(boolean z2) {
        TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
        if (trayVisibilityController != null) {
            trayVisibilityController.setVisibleByCoverState(z2);
            this.mTrayVisibilityController.updateTrayVisible();
            setUiState(z2 ? 0 : 2);
        }
    }

    public void setEdgeArea(int i6) {
        this.mEdgeArea = i6;
        j.f13888a = i6;
        updateActiveEdgeArea();
        clearCachedDescriptionView();
    }

    public void setImmersiveMode(boolean z2) {
        TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
        if (trayVisibilityController != null) {
            trayVisibilityController.setVisibleByImmersiveMode(!z2);
        }
    }

    public void setMarginSettingView(int i6) {
        CocktailSettingView cocktailSettingView = this.mSettingBtnLayout;
        cocktailSettingView.b(this.mEdgeArea, j.g(cocktailSettingView.getContext()) + i6);
    }

    public void setTriggerClickListener() {
        AbstractTrayState abstractTrayState = this.mUiState;
        if (abstractTrayState instanceof TrayStateTrigger) {
            ((TrayStateTrigger) abstractTrayState).setTriggerClickListener();
        }
    }

    public void setUiState(int i6) {
        if (i6 != 0) {
            j.f13896i = false;
        }
        StringBuilder sbF = b3.f("setUiState ", i6, " : ");
        AbstractTrayState abstractTrayState = this.mUiState;
        if (abstractTrayState != null) {
            abstractTrayState.resetAnim();
        }
        boolean z2 = this.mContext.getResources().getConfiguration().orientation == 2;
        if ((!xj.a.f25723i || y.j(this.mContext)) && z2) {
            sbF.append("-isHideByOrientationPolicy : ");
            sbF.append(z2);
            sbF.append(" isFolded : ");
            sbF.append(y.j(this.mContext));
            sbF.append(" ");
            i6 = 2;
        }
        if (xj.a.f25725k && y.j(this.mContext)) {
            sbF.append("-Winner Folded ");
            i6 = 2;
        }
        if (hi.a.f0(this.mContext)) {
            sbF.append("-Connected SmartView ");
            i6 = 2;
        }
        this.mPrevTrayState = getCurrentUiState();
        if (i6 == 0) {
            TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
            boolean z3 = trayVisibilityController == null || !trayVisibilityController.isTrayVisible();
            boolean z9 = this.mSettingEdgePanelEnabled;
            if (!z9 || z3) {
                sbF.append(!z9 ? "-isDisabled " : "");
                sbF.append(z3 ? "-isHideByTrayVisibilityState " : "");
                if (this.mUiState instanceof TrayStateHide) {
                    sbF.append(" already 2");
                    Log.i(TAG, sbF.toString());
                    return;
                }
                i6 = 2;
            } else if (this.mUiState instanceof TrayStateTrigger) {
                if (this.mWindow.getAttributes().width != AbstractTrayState.CONST_WINDOW_SIZE_TRIGGER) {
                    this.mUiState.cancelAnim();
                    this.mUiState.onEnterState();
                    sbF.append(" re-enter ");
                } else {
                    ((TrayStateTrigger) this.mUiState).requestShowTriggerView();
                    sbF.append(" already ");
                }
                sbF.append(0);
                Log.i(TAG, sbF.toString());
                return;
            }
        } else if (i6 != 1) {
            if (i6 == 2 && (this.mUiState instanceof TrayStateHide)) {
                sbF.append(" already 2");
                Log.i(TAG, sbF.toString());
                return;
            }
        } else if (!this.mSettingEdgePanelEnabled) {
            i6 = 2;
        } else if (this.mUiState instanceof TrayStateFullWindow) {
            sbF.append(" already 1");
            Log.i(TAG, sbF.toString());
            return;
        }
        AbstractTrayState abstractTrayState2 = this.mUiState;
        if (abstractTrayState2 != null) {
            abstractTrayState2.onExitState();
        }
        if (i6 == 1) {
            this.mUiState = new TrayStateFullWindow(this.mContext, this.mRequestor);
            SALoggingUtils.loggingBackgroundProcess(this.mContext);
        } else if (i6 != 2) {
            this.mUiState = new TrayStateTrigger(this.mContext, this.mRequestor);
        } else {
            this.mUiState = new TrayStateHide(this.mContext, this.mRequestor);
        }
        this.mUiState.onEnterState();
        this.mTriggerContainer.setUiState(i6);
        updateCocktailbarVisibility(i6);
        sbF.append(this.mPrevTrayState);
        sbF.append(" --> ");
        sbF.append(getCurrentUiState());
        Log.i(TAG, sbF.toString());
    }

    public void setUserComplete(boolean z2) {
        TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
        if (trayVisibilityController != null) {
            trayVisibilityController.setUserComplete(z2);
            this.mTrayVisibilityController.updateTrayVisible();
            setUiState(this.mTrayVisibilityController.isTrayVisible() ? 0 : 2);
        }
    }

    public void setVisibilitySettingView(int i6) {
        if (i6 == 0) {
            this.mSettingBtnLayout.d();
        } else {
            this.mSettingBtnLayout.a();
        }
    }

    public void setVisibleByEdgePolicy(boolean z2) {
        if (this.mUiState == null) {
            return;
        }
        this.mHandler.removeMessages(3);
        if (this.mUiState.getUiState() == 1) {
            Handler handler = this.mHandler;
            handler.sendMessageDelayed(handler.obtainMessage(3, Boolean.valueOf(z2)), 500L);
        } else {
            Handler handler2 = this.mHandler;
            handler2.sendMessageDelayed(handler2.obtainMessage(3, Boolean.valueOf(z2)), 0L);
        }
    }

    public void setVisibleBySip(boolean z2) {
        TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
        if (trayVisibilityController != null) {
            trayVisibilityController.setVisibleBySip(z2);
            this.mTrayVisibilityController.updateTrayVisible();
        }
    }

    public void setWindow(Window window) {
        this.mWindow = window;
        CocktailBlurManager.getInstance(this.mContext).setWindow(this.mWindow);
    }

    public void setWindowType(int i6) {
        TrayVisibilityController trayVisibilityController;
        if (i6 != 2) {
            if (i6 != 1 || (trayVisibilityController = this.mTrayVisibilityController) == null) {
                return;
            }
            trayVisibilityController.setFullScreenType(false);
            this.mTrayVisibilityController.updateTrayVisible();
            return;
        }
        TrayVisibilityController trayVisibilityController2 = this.mTrayVisibilityController;
        if (trayVisibilityController2 != null) {
            trayVisibilityController2.setFullScreenType(true);
            this.mTrayVisibilityController.updateTrayVisible();
        }
        if (getCurrentUiState() != 2) {
            setUiState(2);
        }
    }

    public void systemUiVisibilityChanged(int i6) {
        if (this.mBgHandler.hasMessages(11)) {
            this.mBgHandler.removeMessages(11);
        }
        BgInnerHandler bgInnerHandler = this.mBgHandler;
        bgInnerHandler.sendMessageDelayed(bgInnerHandler.obtainMessage(11, Integer.valueOf(i6)), this.mUiState instanceof TrayStateFullWindow ? 0L : 100L);
    }

    public void unhideTray() {
        if (getCurrentUiState() != 2) {
            this.mUiState.onUpdateVisible();
            return;
        }
        TrayVisibilityController trayVisibilityController = this.mTrayVisibilityController;
        if (trayVisibilityController == null || !trayVisibilityController.isTrayVisible()) {
            return;
        }
        setUiState(0);
    }

    public void updateDisplayCutout() {
        el.b bVar = this.mTriggerContainer;
        if (bVar == null || !xj.a.f25724j) {
            return;
        }
        Rect rect = p.f13903a;
        Rect rect2 = bVar.f9884x;
        if (rect2.equals(rect)) {
            return;
        }
        rect2.set(rect);
        bVar.i();
    }

    public void updateEdgeSetting() {
        this.mSettingEdgePanelEnabled = zn.a.I(this.mContext);
        Log.i(TAG, "updateEdgeSetting: edge enable setting= panel : " + this.mSettingEdgePanelEnabled);
        if (this.mSettingEdgePanelEnabled) {
            requestTrayVisibility();
        } else {
            setCocktailBarWindowType(1);
        }
    }

    public void updateWindowParam(WindowManager.LayoutParams layoutParams) {
        if (this.mHandler.hasMessages(1)) {
            this.mHandler.removeMessages(1);
        }
        Handler handler = this.mHandler;
        handler.sendMessage(handler.obtainMessage(1, layoutParams));
    }

    public void viewDataChanged(cl.h hVar, int i6) {
        viewDataChangedForDescriptionView(hVar, i6);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateDescriptionLayout(cl.d dVar) {
        if (dVar == null) {
            Log.i(TAG, "updateDescriptionLayout invalid panelview");
            this.mPanelDescriptionContainer.removeAllViewsInLayout();
            return;
        }
        Cocktail cocktail = dVar.getCocktail();
        if (cocktail == null) {
            Log.i(TAG, "updateDescriptionLayout invalid cocktail");
            this.mPanelDescriptionContainer.removeAllViewsInLayout();
            return;
        }
        if (cocktail.getProviderInfo().labelHide) {
            Log.i(TAG, "updateDescriptionLayout labelHide");
            this.mPanelDescriptionContainer.setVisibility(8);
            this.mPanelDescriptionContainer.removeAllViewsInLayout();
            return;
        }
        ValueAnimator valueAnimator = this.mDescriptionAnim;
        if (valueAnimator != null && valueAnimator.isStarted()) {
            this.mDescriptionAnim.end();
            this.mDescriptionAnim = null;
        }
        this.mPanelDescriptionContainer.setVisibility(0);
        el.d matchedDescriptionView = getMatchedDescriptionView(dVar);
        this.mPanelDescriptionContainer.removeAllViews();
        if (matchedDescriptionView != null) {
            this.mPanelDescriptionContainer.addView(matchedDescriptionView);
            matchedDescriptionView.i(dVar);
        } else {
            View childAt = this.mPanelDescriptionContainer.getChildAt(0);
            View nextDescriptionView = getNextDescriptionView(dVar);
            this.mPanelDescriptionContainer.addView(nextDescriptionView);
            setDescriptionAnim(childAt, nextDescriptionView);
        }
        applySecurityPanelDescriptionView();
    }
}
