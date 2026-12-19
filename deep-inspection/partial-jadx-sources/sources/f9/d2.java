package f9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class d2 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f10493e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ e2 f10494h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f10495i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d2(e2 e2Var, Continuation continuation) {
        super(continuation);
        this.f10494h = e2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f10493e = obj;
        this.f10495i |= Integer.MIN_VALUE;
        return this.f10494h.a(0, 0, this);
    }
}
