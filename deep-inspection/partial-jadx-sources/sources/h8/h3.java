package h8;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class h3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ j3 f12838e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Integer f12839h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h3(j3 j3Var, Integer num, Continuation continuation) {
        super(2, continuation);
        this.f12838e = j3Var;
        this.f12839h = num;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h3(this.f12838e, this.f12839h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        h3 h3Var = (h3) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        h3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        StringBuilder sb2 = new StringBuilder("updated value : ");
        Integer num = this.f12839h;
        sb2.append(num);
        String string = sb2.toString();
        j3 j3Var = this.f12838e;
        LogTagBuildersKt.info(j3Var, string);
        if (num != null) {
            j3Var.f12846j = num.intValue();
            j3Var.a(j3Var.f12847k);
        }
        return mm.n.f17980a;
    }
}
