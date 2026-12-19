package df;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f8854e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ f f8855h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f8856i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(f fVar, Continuation continuation) {
        super(continuation);
        this.f8855h = fVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f8854e = obj;
        this.f8856i |= Integer.MIN_VALUE;
        return this.f8855h.l(null, this);
    }
}
