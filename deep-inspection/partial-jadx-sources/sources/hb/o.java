package hb;

import android.graphics.Point;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13130e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f13131h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f13131h = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        o oVar = new o(this.f13131h, continuation);
        oVar.f13130e = obj;
        return oVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        o oVar = (o) create((Point) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        oVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Point point = (Point) this.f13130e;
        int i6 = point.x;
        i0 i0Var = this.f13131h;
        i0Var.E = i6;
        int i10 = point.y;
        i0Var.F = i10;
        String strD0 = i0Var.d0();
        StringBuilder sbS = android.support.v4.media.e.s("initGrid cover ", i6, " ", i10, " ");
        sbS.append(strD0);
        LogTagBuildersKt.info(i0Var, sbS.toString());
        return mm.n.f17980a;
    }
}
