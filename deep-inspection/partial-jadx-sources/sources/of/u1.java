package of;

import android.appwidget.AppWidgetHostView;
import android.content.Context;
import android.graphics.Point;
import android.view.MotionEvent;
import android.view.View;
import com.honeyspace.ui.common.CellLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class u1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ CellLayout f19282e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppWidgetHostView f19283h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ lf.h0 f19284i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ n2 f19285j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Context f19286k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ int f19287l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ Point f19288m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u1(CellLayout cellLayout, AppWidgetHostView appWidgetHostView, lf.h0 h0Var, n2 n2Var, Context context, int i6, Point point, Continuation continuation) {
        super(2, continuation);
        this.f19282e = cellLayout;
        this.f19283h = appWidgetHostView;
        this.f19284i = h0Var;
        this.f19285j = n2Var;
        this.f19286k = context;
        this.f19287l = i6;
        this.f19288m = point;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new u1(this.f19282e, this.f19283h, this.f19284i, this.f19285j, this.f19286k, this.f19287l, this.f19288m, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        u1 u1Var = (u1) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        u1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        CellLayout cellLayout = this.f19282e;
        AppWidgetHostView appWidgetHostView = this.f19283h;
        lf.h0 h0Var = this.f19284i;
        cellLayout.addItem(appWidgetHostView, h0Var.f16956s, h0Var.f16957t, h0Var.f16953p, h0Var.f16954q);
        fd.e eVar = new fd.e(this.f19285j, this.f19286k, this.f19287l, this.f19288m, this.f19284i);
        AppWidgetHostView appWidgetHostView2 = this.f19283h;
        appWidgetHostView2.setOnLongClickListener(eVar);
        final n2 n2Var = this.f19285j;
        final Context context = this.f19286k;
        final int i6 = this.f19287l;
        final Point point = this.f19288m;
        final lf.h0 h0Var2 = this.f19284i;
        appWidgetHostView2.setOnTouchListener(new View.OnTouchListener() { // from class: of.t1
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                n2 n2Var2 = n2Var;
                int i10 = i6;
                Point point2 = point;
                lf.h0 h0Var3 = h0Var2;
                if (motionEvent.getAction() != 0 || motionEvent.getButtonState() != 2) {
                    return false;
                }
                Context context2 = context;
                gi.k.l(context2, "context");
                gi.k.l(view, "view");
                n2.a(n2Var2, context2, i10, point2, h0Var3, view);
                return false;
            }
        });
        appWidgetHostView2.setOnFocusChangeListener(new af.d(this.f19285j, h0Var, 1));
        return mm.n.f17980a;
    }
}
