package v8;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class q extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public i0 f24337e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f24338h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i0 f24339i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f24340j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(i0 i0Var, Continuation continuation) {
        super(continuation);
        this.f24339i = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f24338h = obj;
        this.f24340j |= Integer.MIN_VALUE;
        return i0.a(this.f24339i, null, false, this);
    }
}
