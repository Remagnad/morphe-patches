package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class u2 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f12003e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ x2 f12004h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f12005i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u2(x2 x2Var, Continuation continuation) {
        super(continuation);
        this.f12004h = x2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f12003e = obj;
        this.f12005i |= Integer.MIN_VALUE;
        return this.f12004h.j(this);
    }
}
