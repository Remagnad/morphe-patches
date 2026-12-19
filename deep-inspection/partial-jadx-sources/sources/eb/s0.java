package eb;

import android.content.res.Configuration;
import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class s0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f9559e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ w0 f9560h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s0(w0 w0Var, Continuation continuation) {
        super(2, continuation);
        this.f9560h = w0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        s0 s0Var = new s0(this.f9560h, continuation);
        s0Var.f9559e = obj;
        return s0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        s0 s0Var = (s0) create((Configuration) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        s0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = "dismiss when config changed " + ((Configuration) this.f9559e);
        w0 w0Var = this.f9560h;
        LogTagBuildersKt.info(w0Var, str);
        w0Var.dismiss();
        return mm.n.f17980a;
    }
}
