package zb;

import android.content.Context;
import android.graphics.PointF;
import android.util.SparseArray;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.ViewConfiguration;
import android.view.animation.AnimationUtils;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.performance.JankWrapper;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.ui.common.touch.TouchController;
import com.honeyspace.ui.common.touch.TouchDirectionDetector;
import dagger.hilt.EntryPoints;
import java.util.Arrays;
import java.util.LinkedHashMap;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import nm.u;
import xb.g0;
import xb.j0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class g implements TouchController, LogTag {
    public final StringBuffer A;
    public long B;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f26273e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyScreenManager f26274h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final um.c f26275i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final um.a f26276j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f26277k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f26278l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f26279m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f26280n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final SparseArray f26281o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f26282p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public float f26283q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public VelocityTracker f26284r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public TouchDirectionDetector f26285s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final PointF f26286t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final mm.j f26287u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final mm.j f26288v;
    public final HoneyGeneratedComponentManager w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final mm.j f26289x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final mm.j f26290y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final mm.j f26291z;

    public g(Context context, HoneyScreenManager honeyScreenManager, g0 g0Var, j0 j0Var) {
        gi.k.m(honeyScreenManager, "honeyScreenManager");
        this.f26273e = context;
        this.f26274h = honeyScreenManager;
        this.f26275i = g0Var;
        this.f26276j = j0Var;
        this.f26281o = new SparseArray();
        this.f26285s = new TouchDirectionDetector(TouchDirectionDetector.Companion.getVERTICAL(), 3, ViewConfiguration.get(context).getScaledTouchSlop());
        this.f26286t = new PointF();
        AppScreen.Normal normal = AppScreen.Normal.INSTANCE;
        this.f26287u = gi.k.G(new e(this, 2));
        this.f26288v = gi.k.G(new e(this, 3));
        this.w = ((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent();
        this.f26289x = gi.k.G(new e(this, 0));
        this.f26290y = gi.k.G(new f(this));
        this.f26291z = gi.k.G(new e(this, 1));
        this.A = new StringBuffer();
    }

    public abstract boolean a();

    public final void b(boolean z2) {
        if (this.f26284r == null) {
            LogTagBuildersKt.info(this, "do not start animation by velocityTracker");
            return;
        }
        boolean z3 = Math.abs(this.f26283q) > 1.0f;
        boolean z9 = z3 && this.f26283q < 0.0f;
        boolean z10 = z3 || this.f26279m > 0.4f;
        this.f26274h.gotoScreenWithAnimation(c(), this.f26279m, true, z10 || z2, z9, false, this.f26278l, Math.max(100L, (long) ((1200 / Math.max(2.0f, Math.abs(Math.abs(this.f26283q) * 0.5f))) * Math.max(0.2f, (!z10 || z9) ? this.f26279m : 1 - this.f26279m))), this.f26283q);
        this.f26277k = false;
        BuildersKt__Builders_commonKt.launch$default((CoroutineScope) this.f26290y.getValue(), null, null, new d(this, null), 3, null);
        boolean zD = gi.k.d(c(), AppScreen.Normal.INSTANCE);
        mm.j jVar = this.f26291z;
        if (zD) {
            SALogging.insertEventLog$default((SALogging) jVar.getValue(), this.f26273e, SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.ENTER_APPS, 0L, this.f26278l ? "0" : "1", null, 40, null);
        } else {
            SALogging.insertEventLog$default((SALogging) jVar.getValue(), this.f26273e, SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.OPEN_SEARCH_APPS_WITH_GESTURE, 0L, null, null, 56, null);
            SALoggingUtils.INSTANCE.sendEvent(SALogging.Constants.Screen.FINDER_PAGE, (12 & 2) != 0 ? "" : SALogging.Constants.Event.START_FINDER_FROM, (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : u.v0(new mm.f("det", "GESTURE")));
        }
    }

    public abstract HoneyState c();

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final void clearTouchOperation() {
        if (this.f26284r != null) {
            b(true);
            this.f26283q = 0.0f;
            e();
        }
    }

    public TouchDirectionDetector d() {
        return this.f26285s;
    }

    public final void e() {
        LogTagBuildersKt.info(this, "recycleVelocityTracker");
        VelocityTracker velocityTracker = this.f26284r;
        if (velocityTracker != null) {
            velocityTracker.recycle();
        }
        this.f26284r = null;
    }

    public abstract String getTag();

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean isScrollableItemTouch(PointF pointF) {
        gi.k.m(pointF, "pointF");
        return (((Number) this.f26275i.invoke(pointF)).intValue() & 1) != 0;
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean isTouchOperation() {
        return this.f26284r != null;
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean onControllerInterceptTouchEvent(MotionEvent motionEvent) {
        if (motionEvent != null && a()) {
            QuickOptionUtil.Companion companion = QuickOptionUtil.Companion;
            if (!companion.isShowQuickOption() && !companion.isDragging()) {
                int actionMasked = motionEvent.getActionMasked();
                int actionIndex = motionEvent.getActionIndex();
                int pointerId = motionEvent.getPointerId(actionIndex);
                this.f26282p = pointerId;
                PointF pointF = this.f26286t;
                SparseArray sparseArray = this.f26281o;
                if (actionMasked == 0) {
                    boolean z2 = a() && motionEvent.getRawY() < ((float) ((WindowBounds) this.f26288v.getValue()).getScreenSizeInGesture().y);
                    this.f26280n = z2;
                    if (!z2) {
                        return false;
                    }
                    sparseArray.put(this.f26282p, new PointF(motionEvent.getRawX(), motionEvent.getRawY()));
                    pointF.set(0.0f, 0.0f);
                } else if (actionMasked != 2) {
                    if (actionMasked == 5 && !this.f26277k) {
                        sparseArray.put(pointerId, new PointF(motionEvent.getRawX(actionIndex), motionEvent.getRawY(actionIndex)));
                    }
                } else {
                    if (sparseArray.get(pointerId) == null || !this.f26280n || isScrollableItemTouch(new PointF(motionEvent.getRawX(), motionEvent.getRawY()))) {
                        return false;
                    }
                    if (((Boolean) this.f26276j.mo181invoke()).booleanValue()) {
                        LogTagBuildersKt.info(this, "scrolling");
                        return false;
                    }
                    pointF.set(motionEvent.getRawX(actionIndex) - ((PointF) sparseArray.get(this.f26282p)).x, motionEvent.getRawY(actionIndex) - ((PointF) sparseArray.get(this.f26282p)).y);
                    if (TouchDirectionDetector.shouldScrollStart$default(d(), pointF, 0.0f, 2, null) && motionEvent.getPointerCount() == 1) {
                        this.f26278l = d().isVerticalPositiveDirection(pointF);
                        if (!((CommonSettingsDataSource) this.f26287u.getValue()).getShowNotificationPanel().getValue().booleanValue() || this.f26278l) {
                            this.f26277k = true;
                            this.B = AnimationUtils.currentAnimationTimeMillis();
                            LogTagBuildersKt.info(this, "initVelocityTracker");
                            this.f26283q = 0.0f;
                            VelocityTracker velocityTracker = this.f26284r;
                            if (velocityTracker != null) {
                                velocityTracker.clear();
                            }
                            VelocityTracker velocityTrackerObtain = this.f26284r;
                            if (velocityTrackerObtain == null) {
                                velocityTrackerObtain = VelocityTracker.obtain();
                            }
                            this.f26284r = velocityTrackerObtain;
                            if (velocityTrackerObtain != null) {
                                velocityTrackerObtain.addMovement(motionEvent);
                            }
                            HoneyScreen screen = this.f26274h.getScreen(HomeScreen.Normal.INSTANCE.getName());
                            if (screen != null) {
                                JankWrapper.INSTANCE.begin((Honey) screen, JankWrapper.CUJ.OPEN_ALL_APPS);
                            }
                            onControllerTouchEvent(motionEvent);
                            return true;
                        }
                    }
                }
                return false;
            }
        }
        boolean zA = a();
        QuickOptionUtil.Companion companion2 = QuickOptionUtil.Companion;
        LogTagBuildersKt.info(this, "onControllerInterceptTouchEvent :: canInterceptTouch() = " + zA + ", QuickOptionUtil.isShowQuickOption() : " + companion2.isShowQuickOption() + " QuickOptionUtil.isDragging : " + companion2.isDragging());
        return false;
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public boolean onControllerTouchEvent(MotionEvent motionEvent) {
        if (a()) {
            QuickOptionUtil.Companion companion = QuickOptionUtil.Companion;
            if (!companion.isShowQuickOption() && !companion.isDragging()) {
                if (((Boolean) this.f26276j.mo181invoke()).booleanValue()) {
                    LogTagBuildersKt.info(this, "scrolling");
                    if (this.f26284r != null) {
                        b(false);
                        e();
                    }
                    return false;
                }
                if (motionEvent != null) {
                    motionEvent.setLocation(motionEvent.getRawX(), motionEvent.getRawY());
                }
                VelocityTracker velocityTracker = this.f26284r;
                if (velocityTracker != null) {
                    velocityTracker.addMovement(motionEvent);
                    velocityTracker.computeCurrentVelocity(1);
                    this.f26283q = velocityTracker.getYVelocity(this.f26282p);
                }
                if (this.f26278l) {
                    this.f26283q *= -1.0f;
                }
                Integer numValueOf = motionEvent != null ? Integer.valueOf(motionEvent.getActionMasked()) : null;
                if (numValueOf == null || numValueOf.intValue() != 0) {
                    StringBuffer stringBuffer = this.A;
                    if (numValueOf != null && numValueOf.intValue() == 2) {
                        SparseArray sparseArray = this.f26281o;
                        float rawY = (sparseArray.get(this.f26282p) == null ? 0.0f : ((PointF) sparseArray.get(this.f26282p)).y - motionEvent.getRawY(motionEvent.getActionIndex())) / 800;
                        this.f26279m = rawY;
                        if (!this.f26278l) {
                            this.f26279m = rawY * (-1.0f);
                        }
                        this.f26279m = Math.max(0.0f, Math.min(1.0f, this.f26279m));
                        if (stringBuffer.length() <= 5000) {
                            long jCurrentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis();
                            String str = String.format("(%f, %d)-", Arrays.copyOf(new Object[]{Float.valueOf(this.f26279m), Long.valueOf(jCurrentAnimationTimeMillis - this.B)}, 2));
                            gi.k.l(str, "format(format, *args)");
                            stringBuffer.append(str);
                            this.B = jCurrentAnimationTimeMillis;
                        }
                        if (this.f26284r != null) {
                            HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(this.f26274h, c(), this.f26279m, false, false, false, false, this.f26278l, 0L, 0.0f, 444, null);
                        }
                    } else if (numValueOf != null && numValueOf.intValue() == 1) {
                        LogTagBuildersKt.info(this, "Swipe Pos(" + getTag() + ") : " + ((Object) stringBuffer) + "End");
                        stringBuffer.setLength(0);
                        this.B = 0L;
                        b(false);
                        e();
                    } else if (numValueOf != null && numValueOf.intValue() == 3) {
                        b(false);
                        e();
                    }
                }
                return true;
            }
        }
        if (this.f26284r != null) {
            b(false);
            e();
        }
        return false;
    }
}
