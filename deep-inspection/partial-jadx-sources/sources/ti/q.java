package ti;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public w f23185e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f23186h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ w f23187i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f23188j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(w wVar, Continuation continuation) {
        super(continuation);
        this.f23187i = wVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f23186h = obj;
        this.f23188j |= Integer.MIN_VALUE;
        return w.a(this.f23187i, this);
    }
}
