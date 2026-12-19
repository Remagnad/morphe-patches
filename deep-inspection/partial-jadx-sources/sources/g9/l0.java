package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class l0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f11851e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f11852h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g1.v f11853i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l0(g1.v vVar, Continuation continuation) {
        super(continuation);
        this.f11853i = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11851e = obj;
        this.f11852h |= Integer.MIN_VALUE;
        return this.f11853i.emit(null, this);
    }
}
