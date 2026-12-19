package ll;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f17289e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f17290h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g1.v f17291i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(g1.v vVar, Continuation continuation) {
        super(continuation);
        this.f17291i = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17289e = obj;
        this.f17290h |= Integer.MIN_VALUE;
        return this.f17291i.emit(null, this);
    }
}
