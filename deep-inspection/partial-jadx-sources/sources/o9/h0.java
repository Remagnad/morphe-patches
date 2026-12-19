package o9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class h0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public k0 f18656e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public l9.a f18657h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f18658i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ k0 f18659j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f18660k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h0(k0 k0Var, Continuation continuation) {
        super(continuation);
        this.f18659j = k0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f18658i = obj;
        this.f18660k |= Integer.MIN_VALUE;
        return k0.d(this.f18659j, null, null, this);
    }
}
