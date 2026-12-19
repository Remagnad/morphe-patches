package ti;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public w f23179e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f23180h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f23181i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f23182j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ w f23183k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f23184l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(w wVar, Continuation continuation) {
        super(continuation);
        this.f23183k = wVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f23182j = obj;
        this.f23184l |= Integer.MIN_VALUE;
        return this.f23183k.r(0, 0, this);
    }
}
