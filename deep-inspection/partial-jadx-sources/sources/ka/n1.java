package ka;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class n1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f16311e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16312h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n1(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16312h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        n1 n1Var = new n1(this.f16312h, continuation);
        n1Var.f16311e = ((Boolean) obj).booleanValue();
        return n1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n1) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f16311e;
        y1 y1Var = this.f16312h;
        boolean zK = y1Var.k();
        mm.n nVar = mm.n.f17980a;
        if (zK && y1Var.h().U0) {
            return nVar;
        }
        String str = z2 ? "Work" : "Personal";
        ga.c cVar = y1Var.f16424v;
        if (cVar == null) {
            gi.k.Z("applistContainerBinding");
            throw null;
        }
        int selectedTabPosition = cVar.f12094j.f12100e.getSelectedTabPosition();
        LogTagBuildersKt.info(y1Var, "setWorkTabModeFlow() it: " + z2 + ", tag: " + str + ", index: " + selectedTabPosition);
        ga.c cVar2 = y1Var.f16424v;
        if (cVar2 == null) {
            gi.k.Z("applistContainerBinding");
            throw null;
        }
        z6.g gVarL = cVar2.f12094j.f12100e.l(selectedTabPosition);
        if (gi.k.d(gVarL != null ? gVarL.f26219a : null, str)) {
            return nVar;
        }
        y1Var.n(str);
        return nVar;
    }
}
