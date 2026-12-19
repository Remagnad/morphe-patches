package ka;

import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class m0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f16302e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16303h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m0(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16303h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        m0 m0Var = new m0(this.f16303h, continuation);
        m0Var.f16302e = ((Boolean) obj).booleanValue();
        return m0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        m0 m0Var = (m0) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        m0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object next;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        if (!this.f16302e) {
            y1 y1Var = this.f16303h;
            ApplistViewModel applistViewModelH = y1Var.h();
            int i6 = y1Var.g().f6632l;
            Iterator it = applistViewModelH.N().iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((ha.e) next).c().getId() == i6));
            ha.e eVar = (ha.e) next;
            if (eVar != null) {
                applistViewModelH.f6655h0.k(eVar, null);
                applistViewModelH.f6651f1 = i6;
            }
        }
        return mm.n.f17980a;
    }
}
