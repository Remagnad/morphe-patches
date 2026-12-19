package of;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19081e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f19082h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ k2.d f19083i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(k2.d dVar, Continuation continuation) {
        super(continuation);
        this.f19083i = dVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f19081e = obj;
        this.f19082h |= Integer.MIN_VALUE;
        return this.f19083i.emit(null, this);
    }
}
