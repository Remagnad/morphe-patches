package ti;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public kotlin.jvm.internal.x f23121e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f23122h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ w f23123i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f23124j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(w wVar, Continuation continuation) {
        super(continuation);
        this.f23123i = wVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f23122h = obj;
        this.f23124j |= Integer.MIN_VALUE;
        return this.f23123i.f(0, 0, null, this);
    }
}
