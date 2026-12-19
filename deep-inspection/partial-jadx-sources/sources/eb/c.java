package eb;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public o0 f9297e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f9298h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ o0 f9299i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f9300j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(o0 o0Var, Continuation continuation) {
        super(continuation);
        this.f9299i = o0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f9298h = obj;
        this.f9300j |= Integer.MIN_VALUE;
        return this.f9299i.j(null, null, null, false, this);
    }
}
