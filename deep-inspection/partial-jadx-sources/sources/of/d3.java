package of;

import android.os.Bundle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.data.SharedDataConstants;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class d3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f19011e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19012h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d3(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19012h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d3 d3Var = new d3(this.f19012h, continuation);
        d3Var.f19011e = ((Number) obj).intValue();
        return d3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d3 d3Var = (d3) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        d3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f19011e;
        b5 b5Var = this.f19012h;
        Bundle bundleI = b5Var.i();
        if (bundleI != null) {
            bundleI.putInt(SharedDataConstants.WORKSPACE_NEXT_PAGE, i6);
            LogTagBuildersKt.info(b5Var, "Save workspace next page : " + i6);
        }
        return mm.n.f17980a;
    }
}
