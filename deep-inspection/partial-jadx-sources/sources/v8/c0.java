package v8;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class c0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f24252e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i0 f24253h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f24254i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c0(i0 i0Var, Continuation continuation) {
        super(continuation);
        this.f24253h = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f24252e = obj;
        this.f24254i |= Integer.MIN_VALUE;
        return this.f24253h.z(null, null, this);
    }
}
