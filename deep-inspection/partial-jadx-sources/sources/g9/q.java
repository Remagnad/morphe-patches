package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class q extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public t f11938e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f11939h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ t f11940i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f11941j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(t tVar, Continuation continuation) {
        super(continuation);
        this.f11940i = tVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11939h = obj;
        this.f11941j |= Integer.MIN_VALUE;
        return t.j(this.f11940i, this);
    }
}
