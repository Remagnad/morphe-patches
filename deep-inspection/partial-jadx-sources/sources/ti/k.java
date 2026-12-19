package ti;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public w f23152e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f23153h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ w f23154i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f23155j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(w wVar, Continuation continuation) {
        super(continuation);
        this.f23154i = wVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f23153h = obj;
        this.f23155j |= Integer.MIN_VALUE;
        return this.f23154i.l(this);
    }
}
