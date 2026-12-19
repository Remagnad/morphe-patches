package hc;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class w0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ float f13539e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ q1 f13540h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w0(q1 q1Var, Continuation continuation) {
        super(2, continuation);
        this.f13540h = q1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        w0 w0Var = new w0(this.f13540h, continuation);
        w0Var.f13539e = ((Number) obj).floatValue();
        return w0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        w0 w0Var = (w0) create(Float.valueOf(((Number) obj).floatValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        w0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        float f10 = this.f13539e;
        HotseatCellLayout hotseatCellLayout = this.f13540h.D;
        if (hotseatCellLayout == null) {
            gi.k.Z("hotseatCellLayout");
            throw null;
        }
        LogTagBuildersKt.info(hotseatCellLayout, "applyIconSetting() iconScale=" + f10);
        hotseatCellLayout.f6972v = f10;
        hotseatCellLayout.y(false);
        return mm.n.f17980a;
    }
}
