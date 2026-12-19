package sa;

import android.content.Context;
import android.graphics.PointF;
import android.util.SparseArray;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.ViewConfiguration;
import android.view.animation.AnimationUtils;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.performance.JankWrapper;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.FinderScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.touch.TouchController;
import com.honeyspace.ui.common.touch.TouchDirectionDetector;
import gi.k;
import i4.e;
import java.util.Arrays;
import mm.j;
import ra.u;
import ta.d;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements TouchController, LogTag {
    public long A;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneyScreenManager f22347e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyScreen f22348h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final um.a f22349i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final um.a f22350j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final AccessibilityUtils f22351k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final d f22352l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final PreferenceDataSource f22353m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f22354n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f22355o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f22356p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public float f22357q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f22358r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final SparseArray f22359s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f22360t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public float f22361u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public VelocityTracker f22362v;
    public final TouchDirectionDetector w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final PointF f22363x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final j f22364y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final StringBuffer f22365z;

    public a(Context context, HoneyScreenManager honeyScreenManager, HoneyScreen honeyScreen, u uVar, u uVar2, AccessibilityUtils accessibilityUtils, d dVar, PreferenceDataSource preferenceDataSource) {
        k.m(honeyScreen, "honeyScreen");
        k.m(accessibilityUtils, "accessibilityUtils");
        k.m(dVar, "saLogging");
        k.m(preferenceDataSource, "preferenceDataSource");
        this.f22347e = honeyScreenManager;
        this.f22348h = honeyScreen;
        this.f22349i = uVar;
        this.f22350j = uVar2;
        this.f22351k = accessibilityUtils;
        this.f22352l = dVar;
        this.f22353m = preferenceDataSource;
        this.f22354n = "AppscreenHomeTouchController";
        this.f22359s = new SparseArray();
        this.w = new TouchDirectionDetector(TouchDirectionDetector.Companion.getVERTICAL(), 3, ViewConfiguration.get(context).getScaledTouchSlop());
        this.f22363x = new PointF();
        this.f22364y = e.n(context, 11);
        this.f22365z = new StringBuffer();
    }

    public final void a(boolean z2) {
        if (this.f22362v == null) {
            return;
        }
        boolean z3 = Math.abs(this.f22361u) > 1.0f;
        boolean z9 = z3 && this.f22361u < 0.0f;
        boolean z10 = z3 || this.f22357q > 0.4f;
        this.f22347e.gotoScreenWithAnimation(c(), this.f22357q, true, z10 || z2, z9, false, this.f22356p, Math.max(100L, (long) ((1200 / Math.max(2.0f, Math.abs(Math.abs(this.f22361u) * 0.5f))) * Math.max(0.2f, (!z10 || z9) ? this.f22357q : 1 - this.f22357q))), this.f22361u);
        this.f22352l.a(this.f22356p ? 3 : 4);
        this.f22355o = false;
    }

    public final boolean b() {
        return k.d(this.f22348h.getCurrentChangeState(), AppScreen.Normal.INSTANCE) && !((Boolean) this.f22349i.mo181invoke()).booleanValue() && !this.f22347e.isOpenFolderMode() && ((Boolean) this.f22350j.mo181invoke()).booleanValue();
    }

    public final HoneyState c() {
        return (!this.f22353m.getHomeUp().getFinderAccess().getValue().getInApps() || this.f22356p) ? HomeScreen.Normal.INSTANCE : FinderScreen.Normal.INSTANCE;
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final void clearTouchOperation() {
        if (this.f22362v != null) {
            a(true);
            this.f22361u = 0.0f;
            VelocityTracker velocityTracker = this.f22362v;
            if (velocityTracker != null) {
                velocityTracker.recycle();
            }
            this.f22362v = null;
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f22354n;
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean isScrollableItemTouch(PointF pointF) {
        return TouchController.DefaultImpls.isScrollableItemTouch(this, pointF);
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean isTouchOperation() {
        return this.f22362v != null;
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean onControllerInterceptTouchEvent(MotionEvent motionEvent) {
        if (motionEvent != null && b()) {
            QuickOptionUtil.Companion companion = QuickOptionUtil.Companion;
            if (!companion.isShowQuickOption() && !companion.isDragging()) {
                LogTagBuildersKt.info(this, "onControllerInterceptTouchEvent ev = " + motionEvent.getAction());
                int actionMasked = motionEvent.getActionMasked();
                int actionIndex = motionEvent.getActionIndex();
                int pointerId = motionEvent.getPointerId(actionIndex);
                this.f22360t = pointerId;
                PointF pointF = this.f22363x;
                SparseArray sparseArray = this.f22359s;
                HoneyScreenManager honeyScreenManager = this.f22347e;
                if (actionMasked == 0) {
                    boolean z2 = motionEvent.getRawY() < ((float) ((WindowBounds) this.f22364y.getValue()).getScreenSizeInGesture().y);
                    this.f22358r = z2;
                    LogTagBuildersKt.info(this, "canIntercept = " + z2);
                    if (!this.f22358r) {
                        return false;
                    }
                    int pointerId2 = motionEvent.getPointerId(motionEvent.getActionIndex());
                    if (honeyScreenManager.getCurrentHoneyScreen() == HoneyScreen.Name.HOME && pointerId2 == 0 && !honeyScreenManager.isOnGoingAnimationRunning()) {
                        LogTagBuildersKt.info(this, "current is home, goto appscreen!");
                        HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f22347e, AppScreen.Normal.INSTANCE, 0.0f, true, false, false, false, false, 0L, 0.0f, 506, null);
                    }
                    sparseArray.put(this.f22360t, new PointF(motionEvent.getRawX(), motionEvent.getRawY()));
                    pointF.set(0.0f, 0.0f);
                } else if (actionMasked != 2) {
                    if (actionMasked == 5 && !this.f22355o) {
                        sparseArray.put(pointerId, new PointF(motionEvent.getRawX(actionIndex), motionEvent.getRawY(actionIndex)));
                    }
                } else {
                    if (sparseArray.get(pointerId) == null || !this.f22358r) {
                        return false;
                    }
                    pointF.set(motionEvent.getRawX(actionIndex) - ((PointF) sparseArray.get(this.f22360t)).x, motionEvent.getRawY(actionIndex) - ((PointF) sparseArray.get(this.f22360t)).y);
                    TouchDirectionDetector touchDirectionDetector = this.w;
                    if (TouchDirectionDetector.shouldScrollStart$default(touchDirectionDetector, pointF, 0.0f, 2, null) && motionEvent.getPointerCount() == 1) {
                        this.f22356p = touchDirectionDetector.isVerticalPositiveDirection(pointF);
                        this.f22355o = true;
                        this.A = AnimationUtils.currentAnimationTimeMillis();
                        this.f22361u = 0.0f;
                        VelocityTracker velocityTrackerObtain = this.f22362v;
                        if (velocityTrackerObtain == null) {
                            velocityTrackerObtain = VelocityTracker.obtain();
                        }
                        this.f22362v = velocityTrackerObtain;
                        if (velocityTrackerObtain != null) {
                            velocityTrackerObtain.clear();
                            velocityTrackerObtain.addMovement(motionEvent);
                        }
                        HoneyScreen screen = honeyScreenManager.getScreen(AppScreen.Normal.INSTANCE.getName());
                        if (screen != null) {
                            JankWrapper.INSTANCE.begin((Honey) screen, JankWrapper.CUJ.CLOSE_ALL_APPS_SWIPE);
                        }
                        onControllerTouchEvent(motionEvent);
                        return true;
                    }
                }
                return false;
            }
        }
        QuickOptionUtil.Companion companion2 = QuickOptionUtil.Companion;
        LogTagBuildersKt.info(this, "onControllerInterceptTouchEvent :: , QuickOptionUtil.isShowQuickOption = " + companion2.isShowQuickOption() + ", QuickOptionUtil.isDragging = " + companion2.isDragging() + ", canInterceptTouch = " + b());
        return false;
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean onControllerTouchEvent(MotionEvent motionEvent) {
        QuickOptionUtil.Companion companion = QuickOptionUtil.Companion;
        if (companion.isShowQuickOption() || companion.isDragging() || this.f22351k.isMoveMode()) {
            return false;
        }
        if (motionEvent != null) {
            motionEvent.setLocation(motionEvent.getRawX(), motionEvent.getRawY());
        }
        VelocityTracker velocityTracker = this.f22362v;
        if (velocityTracker != null) {
            velocityTracker.addMovement(motionEvent);
            velocityTracker.computeCurrentVelocity(1);
            this.f22361u = velocityTracker.getYVelocity(this.f22360t);
        }
        if (this.f22356p) {
            this.f22361u *= -1.0f;
        }
        Integer numValueOf = motionEvent != null ? Integer.valueOf(motionEvent.getActionMasked()) : null;
        if (numValueOf == null || numValueOf.intValue() != 0) {
            StringBuffer stringBuffer = this.f22365z;
            if (numValueOf != null && numValueOf.intValue() == 2) {
                SparseArray sparseArray = this.f22359s;
                if (sparseArray.get(this.f22360t) == null) {
                    return false;
                }
                float rawY = (((PointF) sparseArray.get(this.f22360t)).y - motionEvent.getRawY(motionEvent.getActionIndex())) / 800;
                this.f22357q = rawY;
                if (!this.f22356p) {
                    this.f22357q = rawY * (-1.0f);
                }
                float f10 = this.f22357q;
                if (f10 > 1.0f) {
                    this.f22357q = 1.0f;
                } else if (f10 < 0.0f) {
                    this.f22357q = 0.0f;
                }
                if (stringBuffer.length() <= 5000) {
                    long jCurrentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis();
                    String str = String.format("(%f, %d)-", Arrays.copyOf(new Object[]{Float.valueOf(this.f22357q), Long.valueOf(jCurrentAnimationTimeMillis - this.A)}, 2));
                    k.l(str, "format(format, *args)");
                    stringBuffer.append(str);
                    this.A = jCurrentAnimationTimeMillis;
                }
                if (this.f22362v != null) {
                    HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f22347e, c(), this.f22357q, false, false, false, false, this.f22356p, 0L, 0.0f, 444, null);
                }
            } else if (numValueOf != null && numValueOf.intValue() == 1) {
                LogTagBuildersKt.info(this, "Swipe Pos(" + this.f22354n + ") : " + ((Object) stringBuffer) + "End");
                stringBuffer.setLength(0);
                this.A = 0L;
                if (this.f22362v != null) {
                    a(false);
                }
                VelocityTracker velocityTracker2 = this.f22362v;
                if (velocityTracker2 != null) {
                    velocityTracker2.recycle();
                }
                this.f22362v = null;
            } else if (numValueOf != null && numValueOf.intValue() == 3) {
                if (this.f22362v != null) {
                    a(false);
                }
                VelocityTracker velocityTracker3 = this.f22362v;
                if (velocityTracker3 != null) {
                    velocityTracker3.recycle();
                }
                this.f22362v = null;
            }
        }
        return true;
    }
}
