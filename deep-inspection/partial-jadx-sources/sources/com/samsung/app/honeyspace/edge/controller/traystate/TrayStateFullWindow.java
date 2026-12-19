package com.samsung.app.honeyspace.edge.controller.traystate;

import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.PointF;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.Log;
import android.view.MotionEvent;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import com.samsung.android.sdk.cover.ScoverState;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingUtils;
import com.samsung.app.honeyspace.edge.controller.blur.CocktailBlurManager;
import com.samsung.app.honeyspace.edge.settings.CheckForUpdateProvider;
import com.sec.android.app.launcher.R;
import hk.j;
import hk.o;
import hk.x;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import wk.i;
import wk.n;

/* JADX INFO: loaded from: classes2.dex */
public class TrayStateFullWindow extends AbstractTrayState {
    private static final int OVER_DRAG_THRESHOLD_DEGREE = 50;
    private static final int OVER_DRAG_THRESHOLD_X = 50;
    private static final String SYSTEM_DIALOG_CLOSE_REASON_KEY = "reason";
    private static final String TAG = "Edge.TrayStateFullWindow";
    private static CloseSystemDialogReceiver mSystemDialogReceiver;
    private AlertDialog mAllAlertDialog;
    private final tk.c mCheckForUpdateManager;
    private final ExecutorService mExecutor;
    private long mFullStateStartTime;
    private boolean mIsOverDragStarted;
    private PointF mStartPosition;
    private AbstractTouchFilter mTouchFilter;

    public class CloseSystemDialogReceiver extends BroadcastReceiver {
        public /* synthetic */ CloseSystemDialogReceiver(TrayStateFullWindow trayStateFullWindow, int i6) {
            this();
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (TextUtils.equals("android.intent.action.CLOSE_SYSTEM_DIALOGS", intent.getAction())) {
                android.support.v4.media.e.y("CloseSystemDialogReceiver: onReceive ", intent.getStringExtra(TrayStateFullWindow.SYSTEM_DIALOG_CLOSE_REASON_KEY), TrayStateFullWindow.TAG);
                TrayStateFullWindow.this.onCloseTray();
            }
        }

        private CloseSystemDialogReceiver() {
        }
    }

    public TrayStateFullWindow(Context context, ITrayStateRequestor iTrayStateRequestor) {
        super(context, iTrayStateRequestor);
        this.mExecutor = Executors.newSingleThreadExecutor();
        this.mCheckForUpdateManager = new tk.c(context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void checkAppUpdate() {
        this.mExecutor.execute(new f(this, 0));
    }

    private void checkNotMadePanel(i iVar) {
        dl.c cVarG = iVar.g();
        ArrayList arrayListC = wk.a.d(this.mContext).c(2);
        printEnabledPanelInfo(cVarG, arrayListC);
        if (arrayListC.size() == cVarG.getCount()) {
            return;
        }
        StringBuilder sb2 = new StringBuilder("There are not made panels id ");
        ArrayList arrayListC2 = cVarG.c();
        for (yj.b bVar : arrayListC) {
            if (!isMadePanel(bVar, arrayListC2)) {
                sb2.append(bVar.b());
                sb2.append(", ");
                hi.a.D(this.mContext).requestToUpdateCocktail(bVar.b());
            }
        }
        Log.w(TAG, sb2.toString());
    }

    private void checkUpdateAvailable() {
        this.mCheckForUpdateManager.l(new tk.b() { // from class: com.samsung.app.honeyspace.edge.controller.traystate.TrayStateFullWindow.2
            @Override // tk.b
            public void onCancelCheck() {
            }

            @Override // tk.b
            public void onFinishCheck(Integer num, boolean z2) {
                Log.i(TrayStateFullWindow.TAG, z2 + " " + num + " 0");
                if (z2 || num.intValue() != 0) {
                    TrayStateFullWindow.this.mRequestor.getSettingButton().f8095h.setVisibility(8);
                } else {
                    TrayStateFullWindow.this.mRequestor.getSettingButton().f8095h.setVisibility(0);
                }
            }
        });
    }

    private void clearOrientation() {
        WindowManager.LayoutParams windowParam = this.mRequestor.getWindowParam();
        windowParam.screenOrientation = -1;
        this.mRequestor.requestUpdateWindowParam(windowParam);
    }

    private void dismissAllDialog() {
        AlertDialog alertDialog = this.mAllAlertDialog;
        if (alertDialog != null) {
            alertDialog.dismiss();
            this.mAllAlertDialog = null;
        }
    }

    private void hideUpdateBadge() {
        new Handler(Looper.getMainLooper()).post(new f(this, 2));
    }

    private boolean isMadePanel(yj.b bVar, ArrayList<cl.d> arrayList) {
        ComponentName provider;
        for (cl.d dVar : arrayList) {
            if (dVar.getCocktail() != null && (provider = dVar.getCocktail().getProvider()) != null && TextUtils.equals(bVar.a(), provider.getClassName())) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$checkAppUpdate$0() {
        if (!this.mCheckForUpdateManager.f() && this.mCheckForUpdateManager.g()) {
            int iD = tk.c.d(this.mContext);
            Context context = this.mContext;
            if (iD == tm.a.O(context, context.getPackageName())) {
                showUpdateBadge();
                return;
            }
        }
        boolean zH = this.mCheckForUpdateManager.h();
        i4.e.t("checkAppUpdate : needToCheckAppUpdate = ", zH, TAG);
        if (zH) {
            checkUpdateAvailable();
        } else if (this.mCheckForUpdateManager.g()) {
            showUpdateBadge();
        } else {
            hideUpdateBadge();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void lambda$hideUpdateBadge$2() {
        this.mRequestor.getSettingButton().f8095h.setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void lambda$showUpdateBadge$1() {
        this.mRequestor.getSettingButton().f8095h.setVisibility(0);
    }

    private void printEnabledPanelInfo(dl.c cVar, ArrayList<yj.b> arrayList) {
        StringBuilder sb2 = new StringBuilder("Enable Panel count : " + cVar.getCount() + " enable Set : ");
        Iterator<yj.b> it = arrayList.iterator();
        while (it.hasNext()) {
            sb2.append(it.next().f26149e);
            sb2.append(", ");
        }
        Log.i(TAG, sb2.toString());
    }

    /* JADX WARN: Code duplicated, block: B:24:0x006c  */
    /* JADX WARN: Code duplicated, block: B:27:0x0071  */
    /* JADX WARN: Code duplicated, block: B:29:0x007a  */
    private boolean processOverDrag(MotionEvent motionEvent) {
        int action = motionEvent.getAction() & ScoverState.TYPE_NFC_SMART_COVER;
        if (action == 0) {
            if (this.mRequestor.getEdgeArea() == 0) {
                this.mTouchFilter = new LeftTouchFilter(this.mContext, this.mRequestor);
            } else {
                this.mTouchFilter = new RightTouchFilter(this.mContext, this.mRequestor);
            }
            this.mPrevBlurBasePosition = new PointF(motionEvent.getRawX(), motionEvent.getRawY());
            this.mStartPosition = new PointF(motionEvent.getRawX(), motionEvent.getRawY());
            this.mTouchFilter.setPrevBlurBasePosition(this.mPrevBlurBasePosition);
            this.mTouchFilter.setValidEvent(true);
            this.mTouchFilter.setIsOverStartThreshold(true);
            this.mTouchFilter.setUseTranslationX(false);
            this.mIsOverDragStarted = false;
        } else if (action == 1) {
            if (this.mTouchFilter != null) {
                this.mTouchFilter = null;
                this.mStartPosition = null;
                if (this.mIsOverDragStarted) {
                    animExtendWindow();
                    return true;
                }
            }
        } else if (action == 2) {
            if (this.mStartPosition != null && !this.mIsOverDragStarted) {
                float fAbs = Math.abs(motionEvent.getRawX() - this.mStartPosition.x);
                if (Math.toDegrees(Math.atan2(fAbs, Math.abs(motionEvent.getRawY() - this.mStartPosition.y))) > 50.0d && fAbs > 50.0f) {
                    this.mIsOverDragStarted = true;
                    this.mTouchFilter.setStartPosition(new PointF(motionEvent.getRawX(), motionEvent.getRawY()));
                }
            }
            AbstractTouchFilter abstractTouchFilter = this.mTouchFilter;
            if (abstractTouchFilter != null && this.mIsOverDragStarted) {
                abstractTouchFilter.onMove(motionEvent, true);
            }
        } else if (action == 6) {
            if (this.mTouchFilter != null) {
                this.mTouchFilter = null;
                this.mStartPosition = null;
                if (this.mIsOverDragStarted) {
                    animExtendWindow();
                    return true;
                }
            }
        }
        return false;
    }

    private void registerCloseSystemDialogReceiver() {
        if (mSystemDialogReceiver == null) {
            Log.i(TAG, "registerCloseSystemDialogReceiver");
            mSystemDialogReceiver = new CloseSystemDialogReceiver(this, 0);
            this.mContext.registerReceiver(mSystemDialogReceiver, new IntentFilter("android.intent.action.CLOSE_SYSTEM_DIALOGS"), 2);
        }
    }

    private void requestCheckUpdateDepensOnRegion() {
        Log.i(TAG, "requestCheckUpdateDepensOnModel()");
        if (!xj.a.f25716b) {
            if (j.h(this.mContext)) {
                return;
            }
            checkAppUpdate();
        } else if (!this.mCheckForUpdateManager.b() && this.mCheckForUpdateManager.f()) {
            showDataTransConfirmDialog();
        } else if (this.mCheckForUpdateManager.b()) {
            Log.i(TAG, "Already got agreement for data cost");
            checkAppUpdate();
        }
    }

    private void setGestureExclusion() {
        int i6 = x.a().f13920a;
        int i10 = x.a().f13921b;
        int i11 = x.a().f13923d;
        int i12 = x.a().f13922c;
        int dimensionPixelSize = this.mContext.getResources().getDimensionPixelSize(R.dimen.navigation_back_gesture_default_width);
        if (this.mRequestor.getEdgeArea() == 0) {
            setExclusionRect(dimensionPixelSize, i10, i6 + i11, i12 + i10);
        } else {
            setExclusionRect(i6, i10, hi.a.J(this.mContext).widthPixels - dimensionPixelSize, i12 + i10);
        }
    }

    private void showDataTransConfirmDialog() {
        AlertDialog alertDialog = this.mAllAlertDialog;
        if (alertDialog != null) {
            alertDialog.dismiss();
        }
        AlertDialog alertDialogZ = k9.c.z(hk.f.b().a(), new o() { // from class: com.samsung.app.honeyspace.edge.controller.traystate.TrayStateFullWindow.1
            @Override // hk.o
            public void getClickedBtn(boolean z2) {
                if (z2) {
                    tk.c cVar = TrayStateFullWindow.this.mCheckForUpdateManager;
                    cVar.getClass();
                    Bundle bundle = new Bundle();
                    bundle.putBoolean("confirmed", true);
                    cVar.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "setDataTransConfirmed", (String) null, bundle);
                    TrayStateFullWindow.this.checkAppUpdate();
                    return;
                }
                tk.c cVar2 = TrayStateFullWindow.this.mCheckForUpdateManager;
                long jCurrentTimeMillis = System.currentTimeMillis();
                cVar2.getClass();
                Bundle bundle2 = new Bundle();
                bundle2.putLong("time", jCurrentTimeMillis);
                cVar2.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "updateTime", (String) null, bundle2);
            }

            @Override // hk.o
            public void onDismiss() {
            }
        });
        this.mAllAlertDialog = alertDialogZ;
        if (alertDialogZ == null || alertDialogZ.getWindow() == null) {
            return;
        }
        this.mAllAlertDialog.getWindow().setType(zn.a.D().f11237e);
        if (this.mAllAlertDialog.isShowing()) {
            return;
        }
        this.mAllAlertDialog.show();
    }

    private void showUpdateBadge() {
        new Handler(Looper.getMainLooper()).post(new f(this, 1));
    }

    private void unregisterCloseSystemDialogReceiver() {
        CloseSystemDialogReceiver closeSystemDialogReceiver = mSystemDialogReceiver;
        if (closeSystemDialogReceiver != null) {
            try {
                this.mContext.unregisterReceiver(closeSystemDialogReceiver);
            } catch (IllegalArgumentException e3) {
                Log.e(TAG, e3.getMessage(), e3);
            }
            mSystemDialogReceiver = null;
        }
    }

    private void updateExitViewVisibility() {
        this.mRequestor.getPanelContainerController().getPanelContainer().setVisibility(8);
        this.mRequestor.getPanelDescriptionContainer().setVisibility(8);
        this.mRequestor.getSettingButton().a();
        this.mRequestor.getIndexView().setVisibility(8);
        this.mRequestor.getOutTouchView().setVisibility(8);
        this.mRequestor.getDragContainer().setVisibility(8);
        if (j.h(this.mContext)) {
            j.p(this.mContext);
        }
    }

    private void updateViewVisibility() {
        this.mRequestor.getPanelContainerController().getPanelContainer().setTranslationX(0.0f);
        this.mRequestor.getPanelContainerController().getPanelContainer().setVisibility(0);
        this.mRequestor.getOutTouchView().setVisibility(0);
        this.mRequestor.getIndexView().d();
        this.mRequestor.getPanelContainerController().getPanelContainer().setAlpha(1.0f);
        this.mRequestor.getPanelDescriptionContainer().setAlpha(1.0f);
        if (this.mRequestor.setMarginSettingView()) {
            this.mRequestor.getSettingButton().d();
        }
        this.mRequestor.getTriggerLayout().setVisibility(8);
        this.mRequestor.getTriggerContainer().findViewById(R.id.trigger_layout_container).setVisibility(8);
        this.mRequestor.updateDescription();
        this.mRequestor.getDragContainer().setVisibility(0);
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTrayState
    public void animCollapseWindow(int i6) {
        WindowManager.LayoutParams windowParam = this.mRequestor.getWindowParam();
        windowParam.flags = (windowParam.flags | 8) & (-131073);
        this.mRequestor.requestUpdateWindowParam(windowParam);
        super.animCollapseWindow(i6);
    }

    /* JADX WARN: Code restructure failed: missing block: B:17:0x003b, code lost:
    
        if (r4 != 6) goto L22;
     */
    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTrayState
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean dispatchTouch(MotionEvent motionEvent) {
        if (isOnTransit()) {
            Log.i(TAG, "touch not works while transit");
            return false;
        }
        if (wk.a.e(this.mContext).f25093d.getCount() == 1) {
            return processOverDrag(motionEvent);
        }
        if (this.mRequestor.getPanelContainerController().detectGesture(motionEvent)) {
            int action = motionEvent.getAction() & ScoverState.TYPE_NFC_SMART_COVER;
            if (action != 1) {
                if (action == 2) {
                    return true;
                }
            }
            motionEvent.setAction(3);
            Log.i(TAG, "Gesture Detect & Set ACTION_CANCEL");
            return true;
        }
        return false;
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTrayState
    public int getUiState() {
        return 1;
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTrayState
    public boolean onCloseTray() {
        j.f13889b = true;
        clearOrientation();
        animCollapseWindow();
        return true;
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTrayState
    public void onEnterState() {
        j.f13889b = false;
        j.f13890c = false;
        SALoggingUtils.initUserActionFlag();
        this.mFullStateStartTime = System.currentTimeMillis();
        onUpdateVisible();
        this.mRequestor.setCocktailBarWindowType(2);
        hi.a.E0((InputMethodManager) this.mContext.getSystemService("input_method"));
        registerCloseSystemDialogReceiver();
        notifyPanelVisibilityChanged(1);
        if (!j.h(this.mContext)) {
            if (n.f25114c == null) {
                n.f25114c = new n();
            }
            n.f25114c.d(this.mContext);
        }
        requestCheckUpdateDepensOnRegion();
        i iVarE = wk.a.e(this.mContext);
        if (j.h(this.mContext)) {
            zj.a aVar = k9.a.f16197m;
            if (aVar == null) {
                k9.a.u0("requestStartListeningIfNeeds");
            } else {
                aVar.requestStartListeningIfNeeds();
            }
        } else {
            checkNotMadePanel(iVarE);
        }
        iVarE.a();
        iVarE.b();
        this.mRequestor.setForegroundServiceStart(true);
        if (iVarE.f25093d.getCount() > 1) {
            setGestureExclusion();
        }
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTrayState
    public void onExitState() {
        if (System.currentTimeMillis() - this.mFullStateStartTime > 2000 || SALoggingUtils.isRevolved() || SALoggingUtils.isPanelClicked()) {
            SALoggingUtils.sendEventLogWithoutSI(this.mContext, SALoggingId.Common.EDGE_PANEL_USE_RATE);
        }
        updateExitViewVisibility();
        unregisterCloseSystemDialogReceiver();
        this.mRequestor.getIndexView().f8090e.removeMessages(3);
        this.mRequestor.getIndexView().f8092i = -1;
        this.mRequestor.getSettingButton().f8096i.removeMessages(0);
        this.mRequestor.getPanelContainerController().cancelGestureDetecting();
        notifyPanelVisibilityChanged(2);
        dismissAllDialog();
        wk.a.f(this.mContext).g(false);
        dl.c cVar = wk.a.e(this.mContext).f25093d;
        if (cVar != null) {
            cVar.m(cVar.f9094i);
        }
        wk.a.e(this.mContext).u(false);
        this.mExecutor.shutdownNow();
        this.mCheckForUpdateManager.a();
        this.mCheckForUpdateManager.m();
    }

    @Override // com.samsung.app.honeyspace.edge.controller.traystate.AbstractTrayState
    public void onUpdateVisible() {
        this.mRequestor.putInputRect(null, 0);
        ITrayStateRequestor iTrayStateRequestor = this.mRequestor;
        Context context = this.mContext;
        WindowManager.LayoutParams windowParam = iTrayStateRequestor.getWindowParam();
        hi.a.A(context, windowParam, this.mRequestor.getWindow());
        iTrayStateRequestor.requestUpdateWindowParam(windowParam);
        updateViewVisibility();
        setExclusionRect(0, 0, 0, 0);
        CocktailBlurManager.getInstance(this.mContext).updateBlurAlpha(1.0f);
    }
}
