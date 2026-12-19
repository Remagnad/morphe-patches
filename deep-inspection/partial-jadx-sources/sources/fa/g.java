package fa;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public q f10864e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f10865h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ q f10866i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f10867j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(q qVar, Continuation continuation) {
        super(continuation);
        this.f10866i = qVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f10865h = obj;
        this.f10867j |= Integer.MIN_VALUE;
        return this.f10866i.l(null, this);
    }
}
