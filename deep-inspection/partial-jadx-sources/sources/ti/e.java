package ti;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f23105e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ w f23106h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f23107i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(w wVar, Continuation continuation) {
        super(continuation);
        this.f23106h = wVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f23105e = obj;
        this.f23107i |= Integer.MIN_VALUE;
        return this.f23106h.e(null, this);
    }
}
