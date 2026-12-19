package g1;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class u extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f11537e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f11538h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ v f11539i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(v vVar, Continuation continuation) {
        super(continuation);
        this.f11539i = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11537e = obj;
        this.f11538h |= Integer.MIN_VALUE;
        return this.f11539i.emit(null, this);
    }
}
