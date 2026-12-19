package of;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class c0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public f0 f18984e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f18985h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f18986i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ f0 f18987j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f18988k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c0(f0 f0Var, Continuation continuation) {
        super(continuation);
        this.f18987j = f0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f18986i = obj;
        this.f18988k |= Integer.MIN_VALUE;
        return this.f18987j.moveItem(0, this);
    }
}
