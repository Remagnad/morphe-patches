package f9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class k1 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f10605e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f10606h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i1 f10607i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k1(i1 i1Var, Continuation continuation) {
        super(continuation);
        this.f10607i = i1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f10605e = obj;
        this.f10606h |= Integer.MIN_VALUE;
        return this.f10607i.emit(null, this);
    }
}
