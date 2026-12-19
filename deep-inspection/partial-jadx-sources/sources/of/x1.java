package of;

import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.graphics.Point;
import android.view.ViewParent;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.reflection.AppWidgetHostViewReflection;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchEvent;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchInfo;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHost;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.common.widget.HoneyAppWidgetProviderInfo;
import com.honeyspace.ui.common.widget.WidgetManagerHelper;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.MainCoroutineDispatcher;

/* JADX INFO: loaded from: classes2.dex */
public final class x1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19359e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f19360h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HoneyAppWidgetProviderInfo f19361i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Context f19362j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f19363k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Point f19364l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ boolean f19365m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ n2 f19366n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ lf.h0 f19367o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ Boolean f19368p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f19369q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ CellLayout f19370r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x1(HoneyAppWidgetProviderInfo honeyAppWidgetProviderInfo, Context context, int i6, Point point, boolean z2, n2 n2Var, lf.h0 h0Var, Boolean bool, kotlin.jvm.internal.z zVar, CellLayout cellLayout, Continuation continuation) {
        super(2, continuation);
        this.f19361i = honeyAppWidgetProviderInfo;
        this.f19362j = context;
        this.f19363k = i6;
        this.f19364l = point;
        this.f19365m = z2;
        this.f19366n = n2Var;
        this.f19367o = h0Var;
        this.f19368p = bool;
        this.f19369q = zVar;
        this.f19370r = cellLayout;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        x1 x1Var = new x1(this.f19361i, this.f19362j, this.f19363k, this.f19364l, this.f19365m, this.f19366n, this.f19367o, this.f19368p, this.f19369q, this.f19370r, continuation);
        x1Var.f19360h = obj;
        return x1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((x1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:32:0x0102  */
    /* JADX WARN: Code duplicated, block: B:33:0x0106  */
    /* JADX WARN: Code duplicated, block: B:35:0x0109  */
    /* JADX WARN: Code duplicated, block: B:36:0x0112  */
    /* JADX WARN: Code duplicated, block: B:39:0x015b A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:40:0x015c  */
    /* JADX WARN: Code duplicated, block: B:43:0x0161  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        AppWidgetHostView appWidgetHostViewCreateWidgetView;
        Object objWithContext;
        boolean z2;
        HoneyAppWidgetHostView honeyAppWidgetHostView;
        Boolean boolBoxBoolean;
        CoroutineContext coroutineContext;
        u1 u1Var;
        ViewParent viewParent;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19359e;
        mm.n nVar = mm.n.f17980a;
        Point point = this.f19364l;
        Context context = this.f19362j;
        lf.h0 h0Var = this.f19367o;
        n2 n2Var = this.f19366n;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
                objWithContext = obj;
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                viewParent = (AppWidgetHostView) this.f19360h;
                uh.a.l0(obj);
            }
            if (viewParent instanceof UniversalSwitchOperable) {
                ((UniversalSwitchOperable) viewParent).setUniversalSwitchInfo(new UniversalSwitchInfo(this.f19367o, null, UniversalSwitchEvent.TYPE_WIDGET, v1.f19313e, n2Var.I, n2Var.f19196p));
            }
            return nVar;
        }
        uh.a.l0(obj);
        boolean z3 = this.f19365m;
        int i10 = this.f19363k;
        AppWidgetProviderInfo launcherAppWidgetInfo = this.f19361i;
        if (launcherAppWidgetInfo == null) {
            gi.k.l(context, "context");
            launcherAppWidgetInfo = new WidgetManagerHelper(context).getLauncherAppWidgetInfo(i10, point);
            if (launcherAppWidgetInfo == null) {
                if (!z3) {
                    n2Var.getClass();
                    LogTagBuildersKt.info(n2Var, "Delete widget that has invalid widget info , widgetId : " + i10 + "  component : " + h0Var.f16952o);
                    n2Var.f19187e.B0("by frv - invalid widget", uh.a.O(h0Var));
                    return nVar;
                }
                launcherAppWidgetInfo = null;
            }
        }
        if (z3) {
            HoneyAppWidgetHost honeyAppWidgetHost = n2Var.f19189i;
            gi.k.l(context, "context");
            appWidgetHostViewCreateWidgetView = honeyAppWidgetHost.createDummyWidget(context);
        } else {
            HoneyAppWidgetHost honeyAppWidgetHost2 = n2Var.f19189i;
            gi.k.l(context, "context");
            appWidgetHostViewCreateWidgetView = honeyAppWidgetHost2.createWidgetView(context, i10, launcherAppWidgetInfo);
            if (AppWidgetHostViewReflection.INSTANCE.getRemoteViewMode(appWidgetHostViewCreateWidgetView) == 2) {
                LogTagBuildersKt.info(n2Var, "Remote view has error so try to retrieve it from main thread");
                MainCoroutineDispatcher immediate = Dispatchers.getMain().getImmediate();
                w1 w1Var = new w1(this.f19366n, this.f19362j, this.f19363k, launcherAppWidgetInfo, null);
                this.f19359e = 1;
                objWithContext = BuildersKt.withContext(immediate, w1Var, this);
                if (objWithContext == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        }
        z2 = appWidgetHostViewCreateWidgetView instanceof HoneyAppWidgetHostView;
        if (z2) {
            ((HoneyAppWidgetHostView) appWidgetHostViewCreateWidgetView).setItemId(h0Var.f16950m);
        }
        h0Var.f16953p = Math.min(h0Var.f16953p, point.x - h0Var.f16956s);
        h0Var.f16954q = Math.min(h0Var.f16954q, point.y - h0Var.f16957t);
        WidgetSizeUtil widgetSizeUtil = n2Var.f19193m;
        int i11 = this.f19363k;
        gi.k.l(context, "context");
        int i12 = h0Var.f16953p;
        int i13 = h0Var.f16954q;
        Point point2 = this.f19364l;
        if (z2) {
            honeyAppWidgetHostView = (HoneyAppWidgetHostView) appWidgetHostViewCreateWidgetView;
        } else {
            honeyAppWidgetHostView = null;
        }
        if (honeyAppWidgetHostView != null) {
            boolBoxBoolean = Boxing.boxBoolean(honeyAppWidgetHostView.isSmartSuggestion());
        } else {
            boolBoxBoolean = null;
        }
        widgetSizeUtil.updateWidgetSizeRanges(i11, context, i12, i13, point2, boolBoxBoolean, Boxing.boxBoolean(false), this.f19368p, n2Var.f19187e.j0());
        coroutineContext = (CoroutineContext) this.f19369q.f16619e;
        u1Var = new u1(this.f19370r, appWidgetHostViewCreateWidgetView, this.f19367o, this.f19366n, this.f19362j, this.f19363k, this.f19364l, null);
        this.f19360h = appWidgetHostViewCreateWidgetView;
        this.f19359e = 2;
        if (BuildersKt.withContext(coroutineContext, u1Var, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        viewParent = appWidgetHostViewCreateWidgetView;
        if (viewParent instanceof UniversalSwitchOperable) {
            ((UniversalSwitchOperable) viewParent).setUniversalSwitchInfo(new UniversalSwitchInfo(this.f19367o, null, UniversalSwitchEvent.TYPE_WIDGET, v1.f19313e, n2Var.I, n2Var.f19196p));
        }
        return nVar;
        appWidgetHostViewCreateWidgetView = (AppWidgetHostView) objWithContext;
        z2 = appWidgetHostViewCreateWidgetView instanceof HoneyAppWidgetHostView;
        if (z2) {
            ((HoneyAppWidgetHostView) appWidgetHostViewCreateWidgetView).setItemId(h0Var.f16950m);
        }
        h0Var.f16953p = Math.min(h0Var.f16953p, point.x - h0Var.f16956s);
        h0Var.f16954q = Math.min(h0Var.f16954q, point.y - h0Var.f16957t);
        WidgetSizeUtil widgetSizeUtil2 = n2Var.f19193m;
        int i14 = this.f19363k;
        gi.k.l(context, "context");
        int i15 = h0Var.f16953p;
        int i16 = h0Var.f16954q;
        Point point3 = this.f19364l;
        if (z2) {
            honeyAppWidgetHostView = (HoneyAppWidgetHostView) appWidgetHostViewCreateWidgetView;
        } else {
            honeyAppWidgetHostView = null;
        }
        if (honeyAppWidgetHostView != null) {
            boolBoxBoolean = Boxing.boxBoolean(honeyAppWidgetHostView.isSmartSuggestion());
        } else {
            boolBoxBoolean = null;
        }
        widgetSizeUtil2.updateWidgetSizeRanges(i14, context, i15, i16, point3, boolBoxBoolean, Boxing.boxBoolean(false), this.f19368p, n2Var.f19187e.j0());
        coroutineContext = (CoroutineContext) this.f19369q.f16619e;
        u1Var = new u1(this.f19370r, appWidgetHostViewCreateWidgetView, this.f19367o, this.f19366n, this.f19362j, this.f19363k, this.f19364l, null);
        this.f19360h = appWidgetHostViewCreateWidgetView;
        this.f19359e = 2;
        if (BuildersKt.withContext(coroutineContext, u1Var, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        viewParent = appWidgetHostViewCreateWidgetView;
        if (viewParent instanceof UniversalSwitchOperable) {
            ((UniversalSwitchOperable) viewParent).setUniversalSwitchInfo(new UniversalSwitchInfo(this.f19367o, null, UniversalSwitchEvent.TYPE_WIDGET, v1.f19313e, n2Var.I, n2Var.f19196p));
        }
        return nVar;
    }
}
