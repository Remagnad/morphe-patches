package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class g0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k0 f11752e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11753h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ k0 f11754i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f11755j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g0(k0 k0Var, Continuation continuation) {
        super(continuation);
        this.f11754i = k0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11753h = obj;
        this.f11755j |= Integer.MIN_VALUE;
        return this.f11754i.g(null, this);
    }
}
