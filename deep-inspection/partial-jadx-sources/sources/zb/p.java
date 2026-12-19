package zb;

import android.content.Context;
import android.graphics.PointF;
import android.util.SparseArray;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import android.view.WindowManager;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneyWindowController;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.honeyspace.ui.common.touch.TouchController;
import com.honeyspace.ui.common.touch.TouchDirectionDetector;
import com.honeyspace.ui.common.util.EditLockPopup;
import xb.g0;
import xb.j0;

/* JADX INFO: loaded from: classes2.dex */
public final class p implements TouchController, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f26332e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyScreenManager f26333h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyScreen f26334i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneyWindowController f26335j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final SystemUiProxy f26336k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final um.c f26337l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final um.a f26338m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final um.a f26339n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f26340o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f26341p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f26342q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final SparseArray f26343r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final PointF f26344s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final mm.j f26345t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final TouchDirectionDetector f26346u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final mm.j f26347v;

    public p(Context context, HoneyScreenManager honeyScreenManager, HoneyScreen honeyScreen, HoneyWindowController honeyWindowController, SystemUiProxy systemUiProxy, g0 g0Var, j0 j0Var, xb.n nVar) {
        gi.k.m(honeyScreenManager, "honeyScreenManager");
        gi.k.m(honeyWindowController, "honeyWindowController");
        this.f26332e = context;
        this.f26333h = honeyScreenManager;
        this.f26334i = honeyScreen;
        this.f26335j = honeyWindowController;
        this.f26336k = systemUiProxy;
        this.f26337l = g0Var;
        this.f26338m = j0Var;
        this.f26339n = nVar;
        this.f26340o = "StatusBarTouchController";
        this.f26343r = new SparseArray();
        this.f26344s = new PointF();
        this.f26345t = gi.k.G(new o(this, 1));
        this.f26346u = new TouchDirectionDetector(TouchDirectionDetector.Companion.getVERTICAL(), 2, ViewConfiguration.get(context).getScaledTouchSlop() * 2);
        this.f26347v = gi.k.G(new o(this, 0));
    }

    public final boolean a() {
        mm.j jVar = this.f26345t;
        Boolean value = ((CommonSettingsDataSource) jVar.getValue()).getShowNotificationPanel().getValue();
        SystemUiProxy systemUiProxy = this.f26336k;
        boolean zIsActive = systemUiProxy.isActive();
        HoneyScreenManager honeyScreenManager = this.f26333h;
        HoneyScreen.Name currentHoneyScreen = honeyScreenManager.getCurrentHoneyScreen();
        HoneyScreen honeyScreen = this.f26334i;
        HoneyState currentHoneyState = honeyScreen.getCurrentHoneyState();
        um.a aVar = this.f26338m;
        LogTagBuildersKt.info(this, "canInterceptTouch showNotificationPanel : " + value + " systemUiProxy.isActive() = " + zIsActive + " honeyScreenManager.currentHoneyScreen : " + currentHoneyScreen + " honeyScreen.currentHoneyState : " + currentHoneyState + " isChildScrolling.invoke() : " + aVar.mo181invoke());
        return honeyScreenManager.getCurrentHoneyScreen() == HoneyScreen.Name.HOME && (gi.k.d(honeyScreen.getCurrentHoneyState(), HomeScreen.Normal.INSTANCE) || gi.k.d(honeyScreen.getCurrentHoneyState(), HomeScreen.Transition.INSTANCE)) && ((CommonSettingsDataSource) jVar.getValue()).getShowNotificationPanel().getValue().booleanValue() && systemUiProxy.isActive() && !EditLockPopup.INSTANCE.isShown() && !((Boolean) aVar.mo181invoke()).booleanValue();
    }

    public final void b(boolean z2) {
        HoneyWindowController honeyWindowController = this.f26335j;
        Context context = this.f26332e;
        WindowManager.LayoutParams windowLayoutParam = honeyWindowController.getWindowLayoutParam(context);
        if (windowLayoutParam != null) {
            if (z2) {
                windowLayoutParam.flags |= 536870912;
            } else {
                windowLayoutParam.flags &= -536870913;
            }
            honeyWindowController.setWindowLayoutParam(context, windowLayoutParam);
        }
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final void clearTouchOperation() {
        TouchController.DefaultImpls.clearTouchOperation(this);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f26340o;
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean isScrollableItemTouch(PointF pointF) {
        gi.k.m(pointF, "pointF");
        return (((Number) this.f26337l.invoke(pointF)).intValue() & 1) != 0;
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean isTouchOperation() {
        return TouchController.DefaultImpls.isTouchOperation(this);
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean onControllerInterceptTouchEvent(MotionEvent motionEvent) {
        if (motionEvent != null && a()) {
            QuickOptionUtil.Companion companion = QuickOptionUtil.Companion;
            if (!companion.isShowQuickOption() && !companion.isDragging()) {
                int actionMasked = motionEvent.getActionMasked();
                int actionIndex = motionEvent.getActionIndex();
                int pointerId = motionEvent.getPointerId(actionIndex);
                this.f26342q = pointerId;
                PointF pointF = this.f26344s;
                SparseArray sparseArray = this.f26343r;
                if (actionMasked == 0) {
                    boolean zA = a();
                    this.f26341p = zA;
                    if (!zA) {
                        return false;
                    }
                    sparseArray.put(this.f26342q, new PointF(motionEvent.getX(), motionEvent.getY()));
                    pointF.set(0.0f, 0.0f);
                } else if (actionMasked == 5) {
                    sparseArray.put(pointerId, new PointF(motionEvent.getX(actionIndex), motionEvent.getY(actionIndex)));
                }
                if (this.f26341p && actionMasked == 2 && sparseArray.get(this.f26342q) != null && !isScrollableItemTouch(new PointF(motionEvent.getRawX(), motionEvent.getRawY()))) {
                    pointF.set(motionEvent.getX(actionIndex) - ((PointF) sparseArray.get(this.f26342q)).x, motionEvent.getY(actionIndex) - ((PointF) sparseArray.get(this.f26342q)).y);
                    boolean zBooleanValue = ((Boolean) this.f26339n.mo181invoke()).booleanValue();
                    TouchDirectionDetector touchDirectionDetector = this.f26346u;
                    if (touchDirectionDetector.shouldScrollStart(pointF, zBooleanValue ? touchDirectionDetector.getTouchSlop() * 2 : touchDirectionDetector.getTouchSlop()) && motionEvent.getPointerCount() == 1) {
                        LogTagBuildersKt.info(this, "start scroll quick panel");
                        motionEvent.setAction(0);
                        SystemUiProxy systemUiProxy = this.f26336k;
                        if (systemUiProxy.isActive()) {
                            motionEvent.getActionMasked();
                            systemUiProxy.onStatusBarMotionEvent(motionEvent);
                        }
                        b(true);
                        return true;
                    }
                }
            }
        }
        return false;
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean onControllerTouchEvent(MotionEvent motionEvent) {
        int action;
        if (a()) {
            QuickOptionUtil.Companion companion = QuickOptionUtil.Companion;
            if (!companion.isShowQuickOption() && !companion.isDragging()) {
                if (motionEvent != null && ((action = motionEvent.getAction()) == 1 || action == 3)) {
                    SystemUiProxy systemUiProxy = this.f26336k;
                    if (systemUiProxy.isActive()) {
                        motionEvent.getActionMasked();
                        systemUiProxy.onStatusBarMotionEvent(motionEvent);
                    }
                    SALogging.insertEventLog$default((SALogging) this.f26347v.getValue(), this.f26332e, SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.OPEN_QUICK_PANEL_WITH_GESTURE, 0L, null, null, 56, null);
                    b(false);
                }
                return true;
            }
        }
        return false;
    }
}
