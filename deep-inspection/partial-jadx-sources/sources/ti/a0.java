package ti;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public b0 f23075e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public w f23076h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f23077i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ b0 f23078j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f23079k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a0(b0 b0Var, Continuation continuation) {
        super(continuation);
        this.f23078j = b0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f23077i = obj;
        this.f23079k |= Integer.MIN_VALUE;
        return this.f23078j.f(null, this);
    }
}
