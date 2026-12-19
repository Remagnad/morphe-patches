package g9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class n1 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f11899e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f11900h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g1.v f11901i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n1(g1.v vVar, Continuation continuation) {
        super(continuation);
        this.f11901i = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f11899e = obj;
        this.f11900h |= Integer.MIN_VALUE;
        return this.f11901i.emit(null, this);
    }
}
