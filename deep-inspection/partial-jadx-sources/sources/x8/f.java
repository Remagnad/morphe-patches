package x8;

import g1.v;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class f extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f25239e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f25240h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ v f25241i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(v vVar, Continuation continuation) {
        super(continuation);
        this.f25241i = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f25239e = obj;
        this.f25240h |= Integer.MIN_VALUE;
        return this.f25241i.emit(null, this);
    }
}
