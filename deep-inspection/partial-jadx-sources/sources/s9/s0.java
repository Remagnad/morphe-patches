package s9;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;

/* JADX INFO: loaded from: classes.dex */
public final class s0 extends ContinuationImpl {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public t0 f22272e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f22273h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public /* synthetic */ Object f22274i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ t0 f22275j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f22276k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s0(t0 t0Var, Continuation continuation) {
        super(continuation);
        this.f22275j = t0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        this.f22274i = obj;
        this.f22276k |= Integer.MIN_VALUE;
        return this.f22275j.a(null, this);
    }
}
