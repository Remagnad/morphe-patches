package hb;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13149e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f13150h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f13150h = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        s sVar = new s(this.f13150h, continuation);
        sVar.f13149e = obj;
        return sVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((s) create((String) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = (String) this.f13149e;
        i0 i0Var = this.f13150h;
        int i6 = i0Var.P;
        mm.n nVar = mm.n.f17980a;
        if (i6 != 1 && !i0Var.S0()) {
            return nVar;
        }
        LogTagBuildersKt.info(i0Var, "initSortType type " + str + " " + i0Var.d0());
        i0Var.Z = str;
        if (!gi.k.d(str, str)) {
            i0Var.Z = str;
        }
        if (!((Boolean) i0Var.f13075l.getValue()).booleanValue()) {
            i0Var.Y0(false);
        }
        return nVar;
    }
}
