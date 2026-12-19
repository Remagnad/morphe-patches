package f9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes.dex */
public final class i1 implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10569e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FlowCollector f10570h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ p1 f10571i;

    public /* synthetic */ i1(FlowCollector flowCollector, p1 p1Var, int i6) {
        this.f10569e = i6;
        this.f10570h = flowCollector;
        this.f10571i = p1Var;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0022  */
    /* JADX WARN: Code duplicated, block: B:28:0x0068  */
    @Override // kotlinx.coroutines.flow.FlowCollector
    public final Object emit(Object obj, Continuation continuation) {
        k1 k1Var;
        boolean zBooleanValue;
        h1 h1Var;
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f10569e;
        FlowCollector flowCollector = this.f10570h;
        p1 p1Var = this.f10571i;
        switch (i6) {
            case 0:
                if (continuation instanceof h1) {
                    h1Var = (h1) continuation;
                    int i10 = h1Var.f10558h;
                    if ((i10 & Integer.MIN_VALUE) != 0) {
                        h1Var.f10558h = i10 - Integer.MIN_VALUE;
                    } else {
                        h1Var = new h1(this, continuation);
                    }
                } else {
                    h1Var = new h1(this, continuation);
                }
                Object obj2 = h1Var.f10557e;
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i11 = h1Var.f10558h;
                if (i11 != 0) {
                    if (i11 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj2);
                    return nVar;
                }
                uh.a.l0(obj2);
                if (!((c1) obj).i(p1Var.getValidChecker())) {
                    return nVar;
                }
                h1Var.f10558h = 1;
                return flowCollector.emit(obj, h1Var) == coroutine_suspended ? coroutine_suspended : nVar;
            default:
                if (continuation instanceof k1) {
                    k1Var = (k1) continuation;
                    int i12 = k1Var.f10606h;
                    if ((i12 & Integer.MIN_VALUE) != 0) {
                        k1Var.f10606h = i12 - Integer.MIN_VALUE;
                    } else {
                        k1Var = new k1(this, continuation);
                    }
                } else {
                    k1Var = new k1(this, continuation);
                }
                Object obj3 = k1Var.f10605e;
                Object coroutine_suspended2 = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                int i13 = k1Var.f10606h;
                if (i13 != 0) {
                    if (i13 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    uh.a.l0(obj3);
                    return nVar;
                }
                uh.a.l0(obj3);
                c1 c1Var = (c1) obj;
                Boolean bool = (Boolean) p1Var.enabledSearchable.get(c1Var.f10464a);
                if (bool != null) {
                    zBooleanValue = bool.booleanValue();
                } else {
                    zBooleanValue = !gi.k.d(c1Var.f10464a, "BRANCH");
                }
                c1Var.f10473j = zBooleanValue;
                k1Var.f10606h = 1;
                return flowCollector.emit(c1Var, k1Var) == coroutine_suspended2 ? coroutine_suspended2 : nVar;
        }
    }
}
