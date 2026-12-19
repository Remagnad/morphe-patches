package hc;

import android.graphics.Point;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class y0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13572e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q1 f13573h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y0(q1 q1Var, Continuation continuation) {
        super(2, continuation);
        this.f13573h = q1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        y0 y0Var = new y0(this.f13573h, continuation);
        y0Var.f13572e = obj;
        return y0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        y0 y0Var = (y0) create((Point) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        y0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Point point = (Point) this.f13572e;
        q1 q1Var = this.f13573h;
        q1Var.p(point);
        HotseatCellLayout hotseatCellLayout = q1Var.D;
        if (hotseatCellLayout != null) {
            hotseatCellLayout.y(false);
            return mm.n.f17980a;
        }
        gi.k.Z("hotseatCellLayout");
        throw null;
    }
}
