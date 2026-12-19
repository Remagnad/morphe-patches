package hb;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class f0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13046e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f13047h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f0(i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f13047h = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f0 f0Var = new f0(this.f13047h, continuation);
        f0Var.f13046e = obj;
        return f0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f0 f0Var = (f0) create((CharSequence) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        f0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        CharSequence charSequence = (CharSequence) this.f13046e;
        i0 i0Var = this.f13047h;
        LogTagBuildersKt.info(i0Var, "setUpdateLabelFlow " + ((Object) charSequence) + " " + i0Var.d0());
        if (!gi.k.d(i0Var.f13095v.getValue(), charSequence.toString())) {
            i0Var.w1(charSequence.toString());
            i0Var.f13061b0.invoke(Boxing.boxInt(i0Var.f13069i));
        }
        return mm.n.f17980a;
    }
}
