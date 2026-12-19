package ll;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f17292e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f17293h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g1.v f17294i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(g1.v vVar, Continuation continuation) {
        super(continuation);
        this.f17294i = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f17292e = obj;
        this.f17293h |= Integer.MIN_VALUE;
        return this.f17294i.emit(null, this);
    }
}
