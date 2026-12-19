package xb;

import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class f0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ m0 f25322e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f0(m0 m0Var, Continuation continuation) {
        super(2, continuation);
        this.f25322e = m0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f0(this.f25322e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f0 f0Var = (f0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        f0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean zIsShowQuickOption = QuickOptionUtil.Companion.isShowQuickOption();
        m0 m0Var = this.f25322e;
        if (zIsShowQuickOption) {
            m0Var.f25354i.close();
        }
        vb.a aVar = m0Var.B;
        if (aVar != null) {
            aVar.e();
        }
        return mm.n.f17980a;
    }
}
