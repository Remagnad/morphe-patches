package zb;

import android.content.Context;
import android.graphics.PointF;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.NavigationSizeSource;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.NaviMode;
import com.honeyspace.sdk.NavigationModeSource;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.ui.common.SPayHandler;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import com.honeyspace.ui.common.touch.TouchController;
import com.honeyspace.ui.common.touch.TouchDirectionDetector;
import com.honeyspace.ui.common.util.PackageUtils;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import xb.g0;
import xb.j0;

/* JADX INFO: loaded from: classes2.dex */
public final class l implements TouchController, LogTag {
    public final mm.j A;
    public final boolean B;
    public final mm.j C;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f26300e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneySharedData f26301h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneyScreen f26302i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final HoneyScreenManager f26303j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final vb.a f26304k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final vb.h f26305l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final um.c f26306m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final SPayHandler f26307n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final AccessibilityUtils f26308o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final um.a f26309p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final NavigationModeSource f26310q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final NavigationSizeSource f26311r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final String f26312s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final TouchDirectionDetector f26313t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public vb.d f26314u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public PointF f26315v;
    public boolean w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final mm.j f26316x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public String f26317y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final mm.j f26318z;

    /* JADX WARN: Multi-variable type inference failed */
    public l(Context context, CoroutineScope coroutineScope, CoroutineDispatcher coroutineDispatcher, HoneySharedData honeySharedData, HoneyScreen honeyScreen, HoneyScreenManager honeyScreenManager, vb.a aVar, vb.h hVar, g0 g0Var, SPayHandler sPayHandler, AccessibilityUtils accessibilityUtils, j0 j0Var, NavigationModeSource navigationModeSource, NavigationSizeSource navigationSizeSource) {
        gi.k.m(coroutineScope, "honeyPotScope");
        gi.k.m(coroutineDispatcher, "defaultDispatcher");
        gi.k.m(honeySharedData, "honeySharedData");
        gi.k.m(honeyScreenManager, "honeyScreenManager");
        gi.k.m(hVar, "pageOverlayMover");
        gi.k.m(sPayHandler, "sPayHandler");
        gi.k.m(accessibilityUtils, "accessibilityUtils");
        this.f26300e = context;
        this.f26301h = honeySharedData;
        this.f26302i = honeyScreen;
        this.f26303j = honeyScreenManager;
        this.f26304k = aVar;
        this.f26305l = hVar;
        this.f26306m = g0Var;
        this.f26307n = sPayHandler;
        this.f26308o = accessibilityUtils;
        this.f26309p = j0Var;
        this.f26310q = navigationModeSource;
        this.f26311r = navigationSizeSource;
        this.f26312s = "MinusOnePageController";
        this.f26313t = new TouchDirectionDetector(TouchDirectionDetector.Companion.getHORIZONTAL(), 3, ViewConfiguration.get(context).getScaledTouchSlop());
        this.f26316x = gi.k.G(new k(this, 2));
        this.f26317y = a().getMediaPageContents().getValue();
        this.f26318z = gi.k.G(new k(this, 3));
        this.A = gi.k.G(new k(this, 0 == true ? 1 : 0));
        int i6 = 1;
        this.B = android.support.v4.media.e.i(context) == 1;
        this.C = gi.k.G(new k(this, i6));
        c(this.f26317y);
        d();
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, coroutineDispatcher, null, new h(this, null), 2, null);
        FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(FlowKt.drop(a().getMediaPageContents(), 1), new i(this, null)), coroutineDispatcher), coroutineScope);
        FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(FlowKt.drop(a().getMediaPage(), 1), new j(this, null)), coroutineDispatcher), coroutineScope);
    }

    public final CommonSettingsDataSource a() {
        return (CommonSettingsDataSource) this.f26316x.getValue();
    }

    public final boolean b() {
        String value = a().getMediaPageContents().getValue();
        return PackageUtils.INSTANCE.isAppEnabled(this.f26300e, value) && gi.k.d(value, this.f26317y);
    }

    public final void c(String str) {
        Boolean boolValueOf = Boolean.valueOf(str.equals("com.google.android.googlequicksearchbox"));
        mm.n nVar = null;
        if (!(boolValueOf.booleanValue() && Rune.Companion.getSUPPORT_GOOGLE_DISCOVER())) {
            boolValueOf = null;
        }
        if (boolValueOf != null) {
            boolValueOf.booleanValue();
            this.f26317y = str;
            nVar = mm.n.f17980a;
        }
        if (nVar == null) {
            this.f26317y = MinusOnePageUtils.BIXBYHOME_PACKAGE_NAME;
        }
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final void clearTouchOperation() {
        TouchController.DefaultImpls.clearTouchOperation(this);
    }

    public final void d() {
        String str = this.f26317y;
        if (!gi.k.d(str, "com.google.android.googlequicksearchbox")) {
            if (gi.k.d(str, MinusOnePageUtils.BIXBYHOME_PACKAGE_NAME)) {
                this.f26314u = this.f26305l;
            }
        } else {
            vb.a aVar = this.f26304k;
            if (aVar != null) {
                this.f26314u = new vb.c(this.f26300e, aVar, this.f26307n);
            }
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f26312s;
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean isScrollableItemTouch(PointF pointF) {
        gi.k.m(pointF, "pointF");
        return (((Number) this.f26306m.invoke(pointF)).intValue() & 2) != 0;
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean isTouchOperation() {
        return TouchController.DefaultImpls.isTouchOperation(this);
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0199  */
    /* JADX WARN: Code duplicated, block: B:22:0x0065  */
    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean onControllerInterceptTouchEvent(MotionEvent motionEvent) {
        boolean z2;
        boolean z3;
        Bundle bundle;
        Bundle bundle2;
        NavigationSizeSource navigationSizeSource;
        if (motionEvent != null) {
            QuickOptionUtil.Companion companion = QuickOptionUtil.Companion;
            if (!companion.isShowQuickOption() && !companion.isDragging() && !this.f26303j.isOnStateTransition()) {
                mm.j jVar = this.f26318z;
                HoneyScreen honeyScreen = this.f26302i;
                NavigationModeSource navigationModeSource = this.f26310q;
                if (navigationModeSource == null || (navigationSizeSource = this.f26311r) == null || !gi.k.d(honeyScreen.getCurrentChangeState(), HomeScreen.Normal.INSTANCE) || navigationModeSource.getMode().getValue() == NaviMode.THREE_BUTTON) {
                    z2 = false;
                } else if (motionEvent.getRawY() > ((WindowBounds) jVar.getValue()).getBaseScreenSize().y - navigationSizeSource.getInfo().getValue().intValue()) {
                    z2 = true;
                } else {
                    z2 = false;
                }
                if (!z2) {
                    PointF pointF = new PointF(motionEvent.getRawX(), motionEvent.getRawY());
                    int action = motionEvent.getAction();
                    if (action != 0) {
                        if (action == 2) {
                            if (this.f26315v == null) {
                                this.f26315v = pointF;
                            }
                            float f10 = pointF.x;
                            PointF pointF2 = this.f26315v;
                            if (pointF2 == null) {
                                gi.k.Z("touchDownCoordinate");
                                throw null;
                            }
                            float f11 = (f10 - pointF2.x) * (this.B ? -1 : 1);
                            if (this.w) {
                                HoneyState currentHoneyState = honeyScreen.getCurrentHoneyState();
                                HomeScreen.Normal normal = HomeScreen.Normal.INSTANCE;
                                if (gi.k.d(currentHoneyState, normal) && gi.k.d(honeyScreen.getCurrentChangeState(), normal)) {
                                    PointF pointF3 = this.f26315v;
                                    if (pointF3 == null) {
                                        gi.k.Z("touchDownCoordinate");
                                        throw null;
                                    }
                                    PointF pointF4 = new PointF(pointF.x, pointF.y);
                                    pointF4.offset(-pointF3.x, -pointF3.y);
                                    if (TouchDirectionDetector.shouldScrollStart$default(this.f26313t, pointF4, 0.0f, 2, null) && f11 > 0.0f && !isScrollableItemTouch(new PointF(motionEvent.getRawX(), motionEvent.getRawY()))) {
                                        vb.d dVar = this.f26314u;
                                        if (dVar != null) {
                                            dVar.g();
                                            return true;
                                        }
                                        gi.k.Z("minusOnePageMover");
                                        throw null;
                                    }
                                }
                            }
                        }
                        return false;
                    }
                    this.f26315v = pointF;
                    if (motionEvent.getRawY() > ((WindowBounds) jVar.getValue()).getScreenSizeInGesture().y) {
                        return false;
                    }
                    if (a().getMediaPage().getValue().booleanValue()) {
                        HoneyState currentHoneyState2 = honeyScreen.getCurrentHoneyState();
                        HomeScreen.Normal normal2 = HomeScreen.Normal.INSTANCE;
                        if (gi.k.d(currentHoneyState2, normal2) && gi.k.d(honeyScreen.getCurrentChangeState(), normal2)) {
                            HoneySharedData honeySharedData = this.f26301h;
                            MutableStateFlow state = HoneySharedDataKt.getState(honeySharedData, SharedDataConstants.WORKSPACE_SHARED_STATE);
                            if ((state == null || (bundle2 = (Bundle) state.getValue()) == null || bundle2.getInt(SharedDataConstants.WORKSPACE_CURRENT_PAGE) != 0) ? false : true) {
                                MutableStateFlow state2 = HoneySharedDataKt.getState(honeySharedData, SharedDataConstants.WORKSPACE_SHARED_STATE);
                                z3 = (state2 != null && (bundle = (Bundle) state2.getValue()) != null && bundle.getInt(SharedDataConstants.WORKSPACE_NEXT_PAGE) == 0) && !((Boolean) this.f26309p.mo181invoke()).booleanValue();
                            }
                        }
                    }
                    this.w = z3;
                }
            }
        }
        return false;
    }

    @Override // com.honeyspace.ui.common.touch.TouchController
    public final boolean onControllerTouchEvent(MotionEvent motionEvent) {
        if (motionEvent == null) {
            return false;
        }
        QuickOptionUtil.Companion companion = QuickOptionUtil.Companion;
        if (companion.isShowQuickOption() || companion.isDragging() || this.f26308o.isMoveMode()) {
            return false;
        }
        if (this.f26315v == null) {
            this.f26315v = new PointF(motionEvent.getRawX(), motionEvent.getRawY());
        }
        float rawX = motionEvent.getRawX();
        PointF pointF = this.f26315v;
        if (pointF == null) {
            gi.k.Z("touchDownCoordinate");
            throw null;
        }
        int i6 = ((int) (rawX - pointF.x)) * (this.B ? -1 : 1);
        vb.d dVar = this.f26314u;
        if (dVar != null) {
            return dVar.a(motionEvent, i6);
        }
        gi.k.Z("minusOnePageMover");
        throw null;
    }
}
