package ie;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i f14366e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f14367h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i f14368i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f14369j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(i iVar, Continuation continuation) {
        super(continuation);
        this.f14368i = iVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f14367h = obj;
        this.f14369j |= Integer.MIN_VALUE;
        return this.f14368i.emit(null, this);
    }
}
